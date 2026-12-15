import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import FormField from './FormField'
import LiveMessage from './LiveMessage'
import Tabs from './Tabs'
import { resolveTabKey } from './tabs-navigation'

describe('FormField', () => {
  it('generates stable IDs, keeps help and error outside label, and wires aria attributes', () => {
    const html = renderToStaticMarkup(
      <FormField
        label="Kullanıcı adı"
        help="En az 3 karakter gir."
        error="Bu alan zorunlu."
        required
      >
        {(props) => <input {...props} type="text" />}
      </FormField>,
    )

    const labelMatch = html.match(/<label for="([^"]+)">([^<]+)<\/label>/)
    expect(labelMatch).not.toBeNull()
    const inputId = labelMatch![1]
    expect(labelMatch![2]).toBe('Kullanıcı adı')

    const helpMatch = html.match(/<p id="([^"]+)" class="a11y-help">En az 3 karakter gir\.<\/p>/)
    expect(helpMatch).not.toBeNull()
    const helpId = helpMatch![1]

    const errorMatch = html.match(/<p id="([^"]+)" role="alert"[^>]*>Bu alan zorunlu\.<\/p>/)
    expect(errorMatch).not.toBeNull()
    const errorId = errorMatch![1]

    expect(html).toContain(`id="${inputId}"`)
    expect(html).toContain(`aria-describedby="${helpId} ${errorId}"`)
    expect(html).toContain('aria-invalid="true"')
    expect(html).toContain('aria-required="true"')
  })

  it('omits error ID from aria-describedby and aria-invalid when error is empty', () => {
    const html = renderToStaticMarkup(
      <FormField id="nickname" label="Takma adın" help="Kural metni" helpId="nickname-rule" error="">
        {(props) => <input {...props} type="text" />}
      </FormField>,
    )

    expect(html).toContain('for="nickname"')
    expect(html).toContain('id="nickname"')
    expect(html).toContain('aria-describedby="nickname-rule"')
    expect(html).not.toContain('aria-invalid="true"')
    expect(html).toContain('role="alert"')
    expect(html).toContain('data-empty="true"')
  })
})

describe('LiveMessage', () => {
  it('maps error to role="alert" and status to role="status"', () => {
    const statusHtml = renderToStaticMarkup(<LiveMessage kind="status" message="Kaydedildi." />)
    expect(statusHtml).toContain('role="status"')
    expect(statusHtml).toContain('Kaydedildi.')
    expect(statusHtml).not.toContain('data-empty="true"')

    const alertHtml = renderToStaticMarkup(<LiveMessage kind="error" message="Hata oluştu." />)
    expect(alertHtml).toContain('role="alert"')
    expect(alertHtml).toContain('Hata oluştu.')
    expect(alertHtml).not.toContain('data-empty="true"')

    const emptyHtml = renderToStaticMarkup(<LiveMessage kind="error" message="" />)
    expect(emptyHtml).toContain('role="alert"')
    expect(emptyHtml).toContain('data-empty="true"')
  })
})

describe('Tabs', () => {
  const items = [
    { id: 'one', label: 'Bir' },
    { id: 'two', label: 'İki' },
    { id: 'three', label: 'Üç' },
  ] as const

  it('renders tablist, tabs with roving tabIndex, and linked tabpanel', () => {
    const html = renderToStaticMarkup(
      <Tabs label="Bölümler" tabs={items} active="two" onChange={() => {}}>
        <p>İkinci içerik</p>
      </Tabs>,
    )

    expect(html).toContain('role="tablist"')
    expect(html).toContain('aria-label="Bölümler"')
    expect(html.match(/role="tab"/g)).toHaveLength(3)
    expect(html.match(/aria-selected="true"/g)).toHaveLength(1)
    expect(html.match(/tabindex="0"/g)).toHaveLength(1)
    expect(html.match(/tabindex="-1"/g)).toHaveLength(2)

    const panelMatch = html.match(/<div role="tabpanel" id="([^"]+)" aria-labelledby="([^"]+)">/)
    expect(panelMatch).not.toBeNull()
    const [, panelId, labelledBy] = panelMatch!
    expect(html).toContain(`id="${labelledBy}"`)
    expect(html).toContain(`aria-controls="${panelId}"`)
    expect(html).toContain('İkinci içerik')
  })

  it('navigates with ArrowRight, ArrowLeft, Home, End and honors disabled guards', () => {
    expect(resolveTabKey(items, 'one', 'ArrowRight')).toBe('two')
    expect(resolveTabKey(items, 'three', 'ArrowRight')).toBe('one')
    expect(resolveTabKey(items, 'one', 'ArrowLeft')).toBe('three')
    expect(resolveTabKey(items, 'two', 'Home')).toBe('one')
    expect(resolveTabKey(items, 'one', 'End')).toBe('three')
    expect(resolveTabKey(items, 'one', 'Enter')).toBeNull()
    expect(resolveTabKey(items, 'one', 'ArrowRight', true)).toBeNull()

    const withDisabled = [
      { id: 'one', label: 'Bir' },
      { id: 'two', label: 'İki', disabled: true },
      { id: 'three', label: 'Üç' },
    ] as const
    expect(resolveTabKey(withDisabled, 'one', 'ArrowRight')).toBe('three')
    expect(resolveTabKey(withDisabled, 'three', 'ArrowLeft')).toBe('one')
  })
})
