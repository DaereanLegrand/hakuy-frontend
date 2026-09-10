// [ALLC-ROLE] DB-backed application roles. `user_roles` is authoritative;
// this enum is the typed client mirror of the backend `app_role` type.
enum AppRole { root, admin }

AppRole? appRoleFromDb(String? raw) {
  switch (raw) {
    case 'root':
      return AppRole.root;
    case 'admin':
      return AppRole.admin;
    default:
      return null;
  }
}

String appRoleToDb(AppRole role) {
  switch (role) {
    case AppRole.root:
      return 'root';
    case AppRole.admin:
      return 'admin';
  }
}
