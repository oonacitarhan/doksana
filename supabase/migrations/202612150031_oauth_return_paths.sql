begin;
alter table doksana_auth.oauth_attempts
  drop constraint if exists oauth_attempts_return_path_check,
  add constraint oauth_attempts_return_path_check
    check (return_path in ('/', '/hesap', '/arsiv', '/siralama'));
commit;
