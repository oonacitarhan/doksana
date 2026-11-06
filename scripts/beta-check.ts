import { readFileSync } from 'node:fs'
import { parseEnv } from 'node:util'
import { checkBetaConnections } from './beta-settings.ts'
try {
  const source=parseEnv(readFileSync('.dev.vars','utf8'))
  const beta=parseEnv(readFileSync('.dev.vars.beta','utf8'))
  const checks=checkBetaConnections({...beta,DATABASE_URL:source.DATABASE_URL})
  for(const check of checks)console.log(`${check.ok?'UYGUN':'EKSİK'} · ${check.label}`)
  console.log('Bu kontrol yalnız bağlantı ayarlarını inceler; kapalı erişim, migration, sağlayıcı yetkisi ve cihaz kabulünü kanıtlamaz.')
  process.exitCode=checks.every(check=>check.ok)?0:1
}catch{
  console.error('Yerel ayar dosyası okunamadı. .dev.vars ve .dev.vars.beta dosyalarını Git dışında hazırla; sırları sohbete gönderme.')
  process.exitCode=1
}
