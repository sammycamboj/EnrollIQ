prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.6'
,p_default_workspace_id=>9528307839725195
,p_default_application_id=>108
,p_default_id_offset=>14551839808697609
,p_default_owner=>'WKSP_CPS510'
);
end;
/
 
prompt APPLICATION 108 - EnrollIQ
--
-- Application Export:
--   Application:     108
--   Name:            EnrollIQ
--   Date and Time:   15:52 Sunday December 20, 2026
--   Exported By:     CPS510_ADMIN
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     26
--       Items:                   32
--       Processes:               28
--       Regions:                 49
--       Buttons:                 39
--       Dynamic Actions:          6
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:             17
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   4
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.1.6
--   Instance ID:     9510704516697862
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_CPS510')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'EnrollIQ')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'UNIVERSITY-ENROLLMENT-SYSTEM108')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'5C0B6426BB3C2357F0E00C850DEC1600F4E1BF2684270E71B7D54EF737B67E3A'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(24144575145437152)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'EnrollIQ'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'EnrollIQ'
,p_created_on=>wwv_flow_imp.dz('20261126235037Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261218232708Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461393232556
,p_version_scn=>'51466581544457'
,p_print_server_type=>'NATIVE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(24145462511437165)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2469215554099805162
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(24146336030437244)
,p_nav_bar_list_template_id=>2849019392706229583
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24140302911437102)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261126235037Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24141053008437130)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24141398099437132)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24140776058437129)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24142323445437135)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24140618562437128)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24141735832437133)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24141981098437134)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24142585082437136)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24142904390437137)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24143157007437139)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG')).to_clob
,p_version_scn=>'SH256:tNGqNT-VaoKqWOwKbAdEqb6C0QO-GMcYRZJLXjScHMo'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24143478002437140)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24144069911437142)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24143822651437141)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24146336030437244)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24159339819437364)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24159966583437366)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(24159339819437364)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24160502997437371)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(24159339819437364)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24145462511437165)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:EDbjFzrw8umxcClgCYVxgJ6kNe-lZVC6QBvFODmLnro'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261127034133Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24161990397453221)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Department Statistics'
,p_static_id=>'adv-1-department-statistics'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24240821824532348)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261126235319Z')
,p_updated_on=>wwv_flow_imp.dz('20261127034133Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24417427700675938)
,p_list_item_display_sequence=>360
,p_list_item_link_text=>'Course'
,p_static_id=>'course'
,p_list_item_link_target=>'f?p=&APP_ID.:48:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'48,49'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24188910724485753)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Course Offerings'
,p_static_id=>'course-offerings'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24241075973535463)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'14'
,p_created_on=>wwv_flow_imp.dz('20261126235844Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000835Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24176328446477863)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Courses with no sections'
,p_static_id=>'courses-with-no-sections'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24240821824532348)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'8'
,p_created_on=>wwv_flow_imp.dz('20261126235725Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000808Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24402705708670279)
,p_list_item_display_sequence=>350
,p_list_item_link_text=>'Department'
,p_static_id=>'department'
,p_list_item_link_target=>'f?p=&APP_ID.:46:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'46,47'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031611Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24461314249684806)
,p_list_item_display_sequence=>390
,p_list_item_link_text=>'Enrollment'
,p_static_id=>'enrollment'
,p_list_item_link_target=>'f?p=&APP_ID.:54:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'54,55'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24172743948475942)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Everyone with their role'
,p_static_id=>'everyone-with-their-role'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24240821824532348)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'6'
,p_created_on=>wwv_flow_imp.dz('20261126235706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000802Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24167633443469783)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'GPA Statistics'
,p_static_id=>'gpa-statistics'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24240821824532348)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
,p_created_on=>wwv_flow_imp.dz('20261126235604Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000756Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24156750816437334)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24444419403681214)
,p_list_item_display_sequence=>380
,p_list_item_link_text=>'Instructor'
,p_static_id=>'instructor'
,p_list_item_link_target=>'f?p=&APP_ID.:52:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'52,53'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24200302279489640)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Instructor Summary'
,p_static_id=>'instructor-summary'
,p_list_item_link_target=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24241075973535463)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235923Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24179749338479841)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Instructors with waitlisted students'
,p_static_id=>'instructors-with-waitlisted-students'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24240821824532348)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'10'
,p_created_on=>wwv_flow_imp.dz('20261126235745Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000814Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24389211302657247)
,p_list_item_display_sequence=>340
,p_list_item_link_text=>'People'
,p_static_id=>'people'
,p_list_item_link_target=>'f?p=&APP_ID.:43:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'43,44'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24240821824532348)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Query Tables'
,p_static_id=>'query-tables'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261127000630Z')
,p_updated_on=>wwv_flow_imp.dz('20261127002742Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24194014720487692)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Section Summary'
,p_static_id=>'section-summary'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24241075973535463)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'16'
,p_created_on=>wwv_flow_imp.dz('20261126235903Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000844Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24431787698678272)
,p_list_item_display_sequence=>370
,p_list_item_link_text=>'Student'
,p_static_id=>'student'
,p_list_item_link_target=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'50,51'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031730Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24183290180482854)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Student Enrollments'
,p_static_id=>'student-enrollments'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(24241075973535463)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'12'
,p_created_on=>wwv_flow_imp.dz('20261126235815Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000822Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24241075973535463)
,p_list_item_display_sequence=>200
,p_list_item_link_text=>'Views'
,p_static_id=>'views'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.::::'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261127000701Z')
,p_updated_on=>wwv_flow_imp.dz('20261127002819Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_eiqlogo_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001F4000001F40806000000CBD6DF8A000000017352474200AECE1CE90000000467414D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA8640000001974455874536F66747761726500';
wwv_flow_imp.g_varchar2_table(2) := '5061696E742E4E455420352E312E313213014774000000B86558496649492A000800000005001A010500010000004A0000001B010500010000005200000028010300010000000200000031010200110000005A00000069870400010000006C0000000000';
wwv_flow_imp.g_varchar2_table(3) := '0000600000000100000060000000010000005061696E742E4E455420352E312E31320000030000900700040000003032333001A00300010000000100000005A0040001000000960000000000000002000100020004000000523938000200070004000000';
wwv_flow_imp.g_varchar2_table(4) := '3031303000000000D9A79A95C9B70B5F0000213C49444154785EEDDD0F709CE75D27702425FE1347B2A3D8B26CCB5AAD9CC48E9B90D4763A1C67DA1EFFA6D00E30B93BBB94361CD71E533A2DB41418CA01696F5AFEB5732D147A07538E36774C710ECA01';
wwv_flow_imp.g_varchar2_table(5) := 'C790E3CADF135792D8897D214E1C275AAD6CC992FF4B8AA2D8B1EC7B1EEB51CE171C59B677F77D77F5F9CCBCF3FE9E6757DED57AF57EDFE7FDFB0D0000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(6) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(7) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(8) := '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000C09534A539B0005DB870616D986D9F695DD4D7D4D4349C6AA08E08F40ABACCC2112AE99AC3F6D2EFE6DEBD7BDF72F6ECD9';
wwv_flow_imp.g_varchar2_table(9) := '6F6C696969BFE38E3B7A5B5B5B97C4FE686262E2E583070F96CF9D3B377EF3CD37FFC5E6CD9B9F0CDD421E58581E7BECB1FF1D169C5015FBF7EFFF64FAAACD5BF8B1B561DA313030F00F17FF916B70E2C489F13D7BF67C39943BC214570C801C6A4E732A';
wwv_flow_imp.g_varchar2_table(10) := '208C625E1DE9409662F0C6002E97CB7F1E9ABB0A85C21B661EB97AEDEDEDAD5BB66C792094BBC28AC1EF0876C827810E0D26866D7F7FFFEF86F2BA82FC727A7A7ABE33CC761D3E7CF813421DF245A0438388011B47CF4343438FF6F6F6BE357557455757';
wwv_flow_imp.g_varchar2_table(11) := 'D7FBC2E8FFBF0B75C80F810E0D2006EB993367DE15CA5DEBD6ADEB9AE9ADAE30FA7FE3F1E3C7F70B75C807815E4161C1762195506BDB172F5EFCE954D7CCCA952B979F3E7DFA805087EC09F40A6A6A6A12E8D45C0CD38989892FA766CDAD58B1E2E62347';
wwv_flow_imp.g_varchar2_table(12) := '8EEC16EA902DE7A157505CA04D4D4D7D6B58B8758D8F8FAF999E9EBEE5FCF9F34BC3433787C79686C08FD392E6E6E625BDBDBDEBC28270D9CC4FC2953DF3CC339FDABC79F3CFA6E645F13B373232F2446767E7EAD4959972B9FC74A150F84EE7AC433604';
wwv_flow_imp.g_varchar2_table(13) := '7A46D268E6D58BD084158125FBF7EF7F6B5757D73B56AF5EBD2A7537ACFEFEFEBF0D2B35BF919A57343939B9F4C48913B78679FB993367DA5F79E59595A1BB3D84C78AEEEEEE62474747FBCC331BD76B033D7E874AA5D26F178BC5B7A5AECC0D0F0FFFE8';
wwv_flow_imp.g_varchar2_table(14) := 'BA75EB3E9F9A400D09F49C990DFA818181077B7A7A36CFF4369EDDBB77FFDE7DF7DDF7FDA9795D5EBB72140D0E0EAE3B7EFCF8BDAB56ADFAA7EBD7AFDF90BAEBDA65027D4798ED9A69E5C3E9D3A75F5CB162C546A374802486D4A14387FE539837A410E8';
wwv_flow_imp.g_varchar2_table(15) := 'F13CE9AA0B2F75F154AE03070E7C7C7474F4C4C517AF53975E292E34D78695BEBD338FE44BA954DA1566F6A7438D39282EA7E208A7ABABEB67C3C2F1EF525743890BFE545655FC1CC3F4F0C68D1B3FDED1D171F7D1A3473F1082FD587AB89E6D2F140AF7';
wwv_flow_imp.g_varchar2_table(16) := 'A43A577A7A7AE29603F734801A13E83916C3A8582CFE5A6A3694F0BB9D4F65CDC4CF73F5EAD5FF214CF70E0D0DFD56EAAE4B4F3DF5D437A512E022819E7F7D030303FB53DD3042B866768A5F0CF675EBD67D22943BC367FBE84C6FFD889BB357AE5CF9CE';
wwv_flow_imp.g_varchar2_table(17) := 'D4CCA53D7BF67C6F2A811A11E83917C3E7C5175FFC93D46C24351FA15F2A7EAE617AB8A7A7E7FED1D1D1CFA4EE7AB17D4D90EA5CDAB061C3F7D88F0EB525D0EBC05D77DDF5442A1B46ADF6A15F490CF6D5AB577F36943B87878787667AB95EF162336166';
wwv_flow_imp.g_varchar2_table(18) := '3F3AD4904027132148331DA15F6A76B4BE76EDDA370D0C0C3C9EBA73AB542AF5A412E05502BD3EF44D4C4CBC9CEA4691BBCBE4C660EFE9E9F9BE72B9FC95D4954BE3E3E3DDA904789540AF0331689E7BEEB91752B32184DF693A95B9123FEB42A1F01327';
wwv_flow_imp.g_varchar2_table(19) := '4F9EFC54EACA9D3367CE74A632D7C267B83C95400D08F43A71E1C285B3A96C082138737B239B18EAEDEDED5F78E595573E9ABA72A5394865AE85B7999BDD2AB01008F43A1102FD4C2A1B45AE17F631D46FBCF1C6DF0BE587667AF2E3861B6E3892CA5C5B';
wwv_flow_imp.g_varchar2_table(20) := 'B162C5442A811A10E875A2D1023DCF23F45931D4C3ECAB61CA55A8B7B5B51D4E25C0AB047A9D08E13295CA8610565072B90FFDB5F218EA5D5D5DE55402BC4AA0D78F863ACABD1E46E8B3F216EA8B162D3A97CADC3A75EAD48B61D637D3026A41A0D789E6';
wwv_flow_imp.g_varchar2_table(21) := 'E6E6861AA1D7DB0153390BF5BE63C78E9D4A752EF5F7F7FF49FACC801A11E8F5A3A146E8178254D68DBC847A7C1F838383FF2D357369EBD6ADB97E7FD088047A9DB8E1861B5E4A654308A15497A734CD86FAE4E4E4CFCCF4642304E623A904B848A0D78F';
wwv_flow_imp.g_varchar2_table(22) := 'DCEF37BD1AF57C8E720CF565CB967D796464E473A92B0B7D478E1C194975AEF4F7F7FF5998D97F0E3526D0C944BD8ED067C550EFECECFCF4C0C0C01FA4AE9A8AAFDFD1D1F1E3A9992BBDBDBD5F4A5B32801A12E864A5EEF6A1BF560CAD9E9E9E1F2D97CB';
wwv_flow_imp.g_varchar2_table(23) := 'FB52574DB5B4B4FCCDA14387FA533317D275F08DCE2103029D4CD4FB087D560CF542A1F0DD478F1E3D91BA6A26BEF6FAF5EB3F969A990B9FC1C9781D7CA373C8864027138D12E8510CB08E8E8E0FA466ADC553D87E25D599191F1F7F397C06770B73C88E';
wwv_flow_imp.g_varchar2_table(24) := '4027130D78E38EBEB1B1B107535D33314057AD5AF5AB59EDCB9FD5D6D6F683C21CB225D0C9C4850B176A12E8E175D68669C71CD3DAF4D4EB12C36CF9F2E55F2C954A7F9ABA6A26BE76DC971F42FDD1D45553D3D3D31F0933FBCD2163029D4C84117A4D0E';
wwv_flow_imp.g_varchar2_table(25) := '8A7BE28927FE32CC76BDDED4DFDFFF409857440CD662B1F8C3870E1DAAF9BDEB53A8DF7FF8F0E1DF4E5D5517F79987D9CE969696878DCE217B029D4C8400A8FA083D8EBE376CD8B03E356B2206DBFAF5EBDF3C313151F32BFBC5D7EEEAEAFAF950EE1C1F';
wwv_flow_imp.g_varchar2_table(26) := '1FAFEA8588CAE5F253699FB930879C10E864A246FBD0B72F5FBEFCA654D74C0CB89B6EBAE98752B3A6E26BC7906D6B6BBBBD542A55FC6A72274F9E9C181C1CFC68A150789B20877C11E864228441A31D14F7FF696969F9DB10A8FF2B356B2E866DB1587C';
wwv_flow_imp.g_varchar2_table(27) := '6F287756E27D8C8D8D4D1D3870E0E3EDEDED9B4298FF7B610EF923D0C94418A1D7C5FDD0AF550AD4779E3E7D3ADE463413F13D84E9E1F83E4273E7C8C8C887E2A6F29947AF2CDED16DCF9E3DBF13CA9DCB972FBF6DD3A64D9F10E4905F021DAA2486DFE2';
wwv_flow_imp.g_varchar2_table(28) := 'C58B7F243533331BEC6BD6ACF9F5B8A93C74ED9C9DA6A6A6DE1342FE279F7DF6D97F1702FF83973EB66AD5AABBB66DDBF6AFE3CF0A72800AD9BB77EFE72E34901022F154A7AA0A2F134F4B9BD30B2FBCF0D3E9E955115E626D7F7F7FDFCCAB5D9FFDFBF7';
wwv_flow_imp.g_varchar2_table(29) := '7F32FDB300FF88113A99A8D5696B598B23DB62B1B8637272F24CEA02A80A814E266AB10F3D84E8D254662A86FA8913277273CD75A031097432518BD3D6FAFBFBEF4965E6BABBBB770D0E0E1E484D808A13E864A21681FEF2CB2FDF99CACCC5517A08F578';
wwv_flow_imp.g_varchar2_table(30) := 'D11780AA10E864A2DA817EE1C285B58542E1BED4CC8BBE74BF70808A13E864A20623F4ED1D1D1DB7A63A17E2283DDE2F3CCB73D381C6D594E6E45C3C6DED9E7BEEF9B1D4AC7B21D4DE77CB2DB754ED46226184BE23CCE20D58E6D4DFDFFFB10D1B36FC52';
wwv_flow_imp.g_varchar2_table(31) := '6AD6C4A143877EACABABEB73A9396FCF3CF3CCA7366FDEFCB3A9494EC4AD4161B67DA675F1A635B78E8E8EF69E3973A6FBFCF9F3EDA16B4958995B125662E37C71982F0AFD67C3CF9D09F378CDFF78DDFDA9F0589CBFD4DEDEFE746F6FEFEC0D7EFAE28A';
wwv_flow_imp.g_varchar2_table(32) := '60AA73E1B5BFEF2572F75E21971AED3CF4B1B1B17F957EB5AAD8BD7BF743E9A5E654EDF3D02F27BCECDAA1A1A1C19977307FCE43CF5EF86F78F576BCF1BBF3E8A38FFEFEC8C8C8B1F8FF530DA74E9D9A08AFF1D74F3EF9E41742B362B7FBBD56F1F54BA5';
wwv_flow_imp.g_varchar2_table(33) := 'D2EFC7F7761971251AB812813E7FE19F5F1B6F2232F34A73CB22D0A3F0D257BCE8CD65586066207CEE1743FCE9A79FFE8543870E0D5CFC9FC8C8F8F8F8D4E38F3FBE2B94350FF7F87A274E9CF8647C1FAFC3F73363F6A193891B6FBCB19AFBD0B7DF72CB';
wwv_flow_imp.g_varchar2_table(34) := '2D37A73AAFE201727B534DCE8470BA18E2213CBF12560E9F0D5DBB366FDEFCB1AEAEAEC2CC33B2D1DADABA64DBB66D1777274D4E4EF6EFDEBDFB77E3FB8CEF77E61955B5BDBDBDFDDFA69A1C12E864A2A5A5E55C2A2B6EDFBE7D6F4E656EC57D8D8542E1';
wwv_flow_imp.g_varchar2_table(35) := '1753931C980DF17859E2E1E1E1C743D7AE109EEF0C21D63AF38C7C59B66CD9E2AD5BB7BE2B94BB0606063E5BCD508FFFF6C4C4C443A9494E3928AE4E34DA4171D3D3D3EFBAE1861B2A7E0A575CF09C3A75EAC07C47E8591C14372BBED723478EEC5E13A4';
wwv_flow_imp.g_varchar2_table(36) := 'AE2BF950988ECE9475A12E0E924A41B8BD542A3D502C16DF3ED35B7FE22D6E8F1D3BF6A9DB6EBBED772AF9B95FC5F7746778DD87530DBC9E46DB871E54657F5BDC279EFEFD79C96A1FFAACA1A1A10FA5B7D270B2FE6CE723BCCDB56174FB959977DC18CA';
wwv_flow_imp.g_varchar2_table(37) := 'E5F273615691D17AFC77C2E7F3C4C57FF8CAEC43CF984DEE348CB04059DBD6D696FB10B9D4B973E76E4865C309A3B5DCDE80277E579E79E6994F4C4C4CF4170A8578BFF89A387CF87039EEF7DEB76FDFAF86F91F8676293D5431DDDDDDB787DFEB8518B0';
wwv_flow_imp.g_varchar2_table(38) := 'F1F74CDD572DFE6C5839F87CF87CDE98BAC839814EC3181C1C7CE7CA952B97A7665D78EAA9A71EE9EFEFFFEBD46C34B90BF4185231E88687871FDBB469D3CFB7B6B62E4E0F55553A0072675757D737DF77DF7DEFBEF7DE7B3F1CE6F787763C9F7B67A954';
wwv_flow_imp.g_varchar2_table(39) := 'FAAB8B4FAC9078F05C985DF3BEF5F833C78F1FFF6008F3FB53177540A0D310E20268E9D2A53F979A75E31DEF78C7339D9D9DEF0E0BDEDDA98B2A89DF91B0D2178F97D8B576EDDA7533BDD517C2FCA1108C6F8FFB975FBB6F3BB6637FB1587CF7D4D4D44F';
wwv_flow_imp.g_varchar2_table(40) := 'A5EE8AE9E9E98907F9FDE9D5847A7AEEFD61E5D81D02EB8C40A7EEC5055008C42FAC5AB56A45EAAA2BCB962D1B0A0BDE4FA766C3A8C50D78E6237E3FC2B4636868E8EBDDDDDDEF49DD3511BE970F8730FFD86B83FCB5E2E36185F47743190F7CACA8F0FA';
wwv_flow_imp.g_varchar2_table(41) := 'F78E8C8CC4FDE0F30DF5B8D5E0F33325F544A0D308B68740FCDE54D7ABBEB0F08FA74A5141B3A3CD30ED5AB76E5DF7C5CE1A89FBCBC3F7F223570AF359E9795F0DDF833F9AE9A99CCECECED5F1BCF5B8623357B0C7C74647477F2335A933029DBA161740';
wwv_flow_imp.g_varchar2_table(42) := '6363635F4ACDBA1517E661E1FF99D4A402E2772384EA274299C968B3ABABEBA7E61BE6B3D2F7E003F14A87A9AB62E279EB6116EF6F70FFE5423DF695CBE54756AF5EBD32755167043A752B2E808686861E5DBE7CF9D2D455EFFA0607070FA69AEB10BF1B';
wwv_flow_imp.g_varchar2_table(43) := 'FDFDFD5F09A1FABED4555361947B2CCCFA665A5727867AF8F95F4BCD6AF87C18ADBFE7D2508F75DC6D552814EE4E5DD421814E5D8A0BA023478EEC59B76E5D57EAAA7B7141DEDDDDFDD650EEBCDC1416B80E9C9B87F8DD880782F5F6F66676C5C030CAFD';
wwv_flow_imp.g_varchar2_table(44) := 'E0D58ECE2F75E79D77FE9F54564518ADFFD2D4D4D4BBE36715A763C78E7DB801765B2D78029DBA9216403BC6C6C60EAE59B3A63375378C1802618A4743FFA3E9A1871EFAE9898909B74F9D430AF33F8F0782A5AE9A3B7AF4E8C930BBA6D1F925FAAA718E';
wwv_flow_imp.g_varchar2_table(45) := 'FAA5962E5DFACB61168F2FB87FD5AA553F79B193BA26D0A90BB3415E2A95E23DD4772D5FBEFCA69947168E071F7CF0506B6BAB4DF2AF2385F9D74298BF217565E2F8F1E3BF1556C0AE79741EC59F7FF1C517FF736A56533CBEC011ED0D42A0936BB3411E';
wwv_flow_imp.g_varchar2_table(46) := '462BF15EE0BB8AC5E2DB661E59984E9E3C595717CEA995F83D191C1CFCCB10E677A6AECC6CDEBCF9C9545E974D9B363D9D4A9817814EEECC86F8E8E8E88F84D1CEFED0B5ABABABEB87661E5DD09E3B7BF66C4DAE6C564FE2F7256EB9E9EEEEDE98BA3233';
wwv_flow_imp.g_varchar2_table(47) := '39397926CCAE77733B5C13814E26C202F87DBB77EF7EE8F1C71FDFF5D8638FFD6198FE2C4C5F0BEDBDF13AD4E129BB3A3A3ABE506F9772ADB653A74E35DC7103D72386F9D1A3473F9A972D374F3FFDF4D7AF7773FB25AABE1F9DC622D0C94458007FC7D6';
wwv_flow_imp.g_varchar2_table(48) := 'AD5BDFB36DDBB61DF7DD77DFF785E96D61FAB6D0BE275D879ACB989A9A5A9D4A666C0F2B7E3F9EEACC3537378FA4F2BAC51583919191C75213AE48A0439D88A3D175EBD67D5F6A2E78F1F33879F2E417533317DEF08637FC592A2B62F1E2C58752095724';
wwv_flow_imp.g_varchar2_table(49) := 'D0A14E8C8F8F7FA7AB78CD48FBCDBFDCDEDEDE9ABA7261E9D2A52FA7B222C2FF777F2AE18A043AD48972B99CE9E95839B3BD582C7E7BAA1B564747C78954E6DAC4C4445C91713060C6043AD48138225DB972E50FA4E682960E84FB426AE64608B5057B84';
wwv_flow_imp.g_varchar2_table(50) := '7B7F7FFFB10A1E0CC83512E85007E2E6F635416A2E684F3DF5D447C2C8F5D6D4CC8DE79F7F7E68A1865A58C9CAC5AD72173A810E391747A4274E9C78203517B4F859F4F6F656FC9EE19570FEFCF9A9542E38023D1F043A992897CB5FDDB367CF571E7FFC';
wwv_flow_imp.g_varchar2_table(51) := 'F147C2F4B761FAFBDDBB773F1946A22FA5A7F0FFC4FDC5FF2CD50BDAFEFDFB3F946E039A3B0B39D0C907814E260A85C2AE6DDBB6BDEB4D6F7AD37785E92D61FA27F7DD77DF96B6B6B6DBC3C317EF2EF6E4934FFEE6C8C8C8E8C51F58C0A6A7A7FD9D0671';
wwv_flow_imp.g_varchar2_table(52) := '74BE7EFDFA0FA766EE84F737994AC8840505B912F74186E9E2DDC5B66CD9F2FECECECE2DA17B67A954FAFACC33169EA1A121FBCE83679F7DF6FD39BFE8D02B690E9910E8E4DA6CC0178BC57F119A3BCBE5F253338F2C0C939393EBC2EC87675A0B571C9D';
wwv_flow_imp.g_varchar2_table(53) := 'AF58B162C17F0E3017814E5D980DF642A1F0B6C3870FE7EAEA60D5B478F1E2377777776F4ACD856C7B676767AE2F7B1BBE9FF1B4B54AEB1B1D1D3D96EADC0ABF7BAAC89240A7AEC460EFEAEA7A3094B93CD2B9D26C6E9FB16FDFBE6F4E659E55FCA0B8F8';
wwv_flow_imp.g_varchar2_table(54) := '7D1F1C1CDC939A3027814EDD890BB930FB6A981A3AD4E366E6302DF8DBC6C6CF61CD9A35EF49CDDC6A6E6EAECA51EEE1FB6EDF3CF322D0A94BB3A13E3D3DFD63333D8D275E4CA65028DC959A0B59BCA35A7BAA73AB5A810EF325D0A95B31D45B5A5A7E7F';
wwv_flow_imp.g_varchar2_table(55) := '6464E473A9AB61C451E9A953A77E343517B4E79F7F3E9ECA987B029DAC0974EA5A0CF5CECECE4F0F0E0E3E9BBA1AC2D9B367DF1A46E76F4CCD052DACD8BC2595B916562E2B7AA735B85A029DBA1743BDBBBB3B1E28D710E2E8FCE8D1A3DF9A9A0B5AFC2C';
wwv_flow_imp.g_varchar2_table(56) := '366EDCF82DA9996B8B162D12E8644AA0D328FA4AA5D25FA5BADE6DEFEAEA7A6FAA17BAED6D6D6D79BE98CCAB962C5932964AC88440A721C4517AB158FC8FA959D78E1F3FBE22950BDEF0F070AECF3DBFD4ADB7DE7A32959009814E2389A3F4BABE446CDC';
wwv_flow_imp.g_varchar2_table(57) := 'C43C3939F923A9B9E01D3D7AB46E2EAAB36CD93207C59129814EC348A3F4BA3EE23D1D0C776F6A2E78AFBCF24A6F2A812B10E8349ABE72B9BC2FD575258ECE87878777A4E682173F8FF5EBD73BD21FE649A0D350E2287DE9D2A5BF999A75258ECE7B7A7A';
wwv_flow_imp.g_varchar2_table(58) := 'BE3735A983EBB7439E08741A4E4747C78954D68D381A1D1A1AFA81D404B86A029D46D477F8F0E152AAEBC2D4D4D4B7168BC5EF4E4D80AB26D0693871B3FBE4E4E4975233F7E2E87C6464E423A909704D043A0D69E3C68D757329D8D3A74F7F57189D6F49';
wwv_flow_imp.g_varchar2_table(59) := '4D806B22D069547D131313B9BF14671C9D9F3D7BF6575213E09A09741A52DCEC7EE0C081A75333B70E1F3EFC2FEBE1D6A040FE09741A5618FDE6FAC0B8383A5FB468D1CFA726C07511E834ACD6D6D6FDA9CCA5C1C1C19D46E75C4958F16B4A25CC49A0D3';
wwv_flow_imp.g_varchar2_table(60) := 'B0366DDA94DB4DEE71747ECB2DB7FC426AC2EB0ADF9565A984390974A8B118E6A552E9A1D6D6D6BAB82D28D96A6A6ABA21953027810EB5B7BD582C7E5BAA012A42A0430DC5D1F9F0F0F0675213E663719AC39C043AD4480CF39191919F5CBB76EDFAD405';
wwv_flow_imp.g_varchar2_table(61) := '57D4D4D424D09917814E23CBDBC565E2DDC33E9C6AAEAC6F7C7C3CF71707AAB610E88B52097312E834AC787199FEFEFED1D4CC543A10EE83A9C93CC4FFBF83070F3E9F9A0B567373F38DA9843909741ADAF9F3E7CFA5326BF140B86F4935F3343D3D7D2C';
wwv_flow_imp.g_varchar2_table(62) := '950B5658B111E8CC8B40A7A185403F9BCACCA403E13E9B9A5C85969696C3A9CCBDA9A9A98A9F8618BF3B1B366C589D9A3027814E43DBBA75EBB787D9CED79B7A7B7B1F0AF3AA499BDA7F6B6D90BAB80AEBD7AFFF7A2A736F6C6CAC359595B4DDF50A982F';
wwv_flow_imp.g_varchar2_table(63) := '814E438BFB61C3F4F01CD3707A6A554C4F4FBFB9582CBE3D35B94A1D1D1D2752997B2FBDF45235021DE64DA04395C4D1F9E4E4E46FA7260DEECC993337A7123221D0A10A629897CBE547DADADA6E4A5D5C9BBEE120D5B976F6EC59814EA6043A54580CF3';
wwv_flow_imp.g_varchar2_table(64) := 'C3870FFF5CA150B83B75718DE22E91919191AFA566AE9D3F7F7E692A2113021D2A6F7B5757D7FB53CD75DAB265CB9FA632D7C28A9C83D7C89440870A8AA3F330A2FCB5D4640109237497682553021D2A248679A954FA526767A7F3862BABAF5C2EEF4D75';
wwv_flow_imp.g_varchar2_table(65) := '6E85FF7FF72D2753021D2A2086F9C4C4C40F158BC5EF485D5448DC8FBE78F1E22FA6666ED9E44ED6043A5446BC00C827534D85757676D6C325605BD21C3221D0EB842368F32B8ECE4747477F2335A98EBE52A9F477A9CE2BA7AD9129815E27047A3EC530';
wwv_flow_imp.g_varchar2_table(66) := '1F1818F8E3D5AB57AF4C5D244D4D4DE75379DDE266F762B198EB830D5B5A5A5C73804C09F43A21D0F3278679B95CFE4C4F4FCFD6D4C525CE9E3D5BE9EF6CDF9123478EA63A779A9B9B2BFE377AFCF8F15B52095724D0EB8740CF9118E6215C3E562814BE';
wwv_flow_imp.g_varchar2_table(67) := '3F75F11AE7CE9DABE8695C7194FECA2BAFFC726AE6CE6DB7DDB62E7E2F52B3225E7AE92547CE336F02BD7E38823627E2423B1ED1BE66CD9A0FA62E2E23846FC55742BBBBBB7FEFD8B163A75233575A5B5BE30ACCF69956654C4D4DD92FCFBC09F43A1142';
wwv_flow_imp.g_varchar2_table(68) := '44A0E7401A81DDEF88F62B9B9E9E5E94CA8A49A3F40753B3E19D3D7BD61DDC9837815E279A9B9B057AC666C33C4C9FBFD8C19CAAB512BA76EDDA3F387AF468DDDC56F57A8495222374E64DA0D78910E8151FED307FC2FCEA552BD0E3287DC992253F919A';
wwv_flow_imp.g_varchar2_table(69) := 'B9F2ECB3CFBE2195151102BD2D95704502BD0EC430E90E52931A13E6D7E6FCF9F3555B096D6B6BFBF3818181475333376EBAE9A677A5EF4B4584CF50A0336F02BD3E6C5FB972E5F2545343C2FCBA54ED66257194DED3D373FFC4C4C4CBA92B17C27AF76D';
wwv_flow_imp.g_varchar2_table(70) := '6156C903E3FCDD336F021D5E470CF3B1B1B17F134A617E0DC2E777632AAB2286FA9933673E9C9A0D277EFF8AC5A27BEA336F02BD0E8C8C8CAC4A25351217A6870F1FFEC4F2E5CB3F9EBAC8A1952B57FE49A954FA8BD4CC8572B9FC7369CBCEF58A5BE656';
wwv_flow_imp.g_varchar2_table(71) := 'A41AAE48A0D781102CDF924A6A202E8C070606FEA8ABABEB7DA98B9C8AA3F4308A7D607070F0F9D495B942A17057985DF766F7B062E0B819AE8A40CFB9182EB7DD76DBDB53932A8A9F7598761C3D7AF4A99E9E9E6DA99B6B5793FDBF31D4BBBBBBDF72F2';
wwv_flow_imp.g_varchar2_table(72) := 'E4C9F1D495B952A9F4C0F58CD2E3CF2E59B2E4A75213E645A0E7DFF6152B563817B58A66833C2C84FF203477757474B4CF3CC2F5E8EAEABAFD7A42ED6AC4506F6F6F8FC73BE442B1588C2BE1D7344A8F9F5958A9FCE8EAD5ABED6AE3AA08F41C8B7FD861';
wwv_flow_imp.g_varchar2_table(73) := 'D4F1C5D4A4C26683BCBFBFFF2BA1B92B2C84BF69E6112A61CD9A359D6156D14BA15E415F983E3453666F7474F4D7AF7185667B58A9FCF154C3BC09F41C9A0D9A63C78EFD431875B8F4E3759AFD3C67A753A74EBD77F7EEDD0F8505EEDEF0F0AEDEDEDE37';
wwv_flow_imp.g_varchar2_table(74) := 'CF3C937A1647E961F6D530E522D4E308BB5C2E3F12BF7FA9EB8AE2738787873F9B9A70559AD29C0CA53FF88B239978204C5830BDB7BBBB7B536C37B0B8D0ADD8AD30A7A7A75B4250B7C6BB538D8D8DAD3D73E6CCFAF3E7CF77B6B4B4ACBCE38E3B36B4B6';
wwv_flow_imp.g_varchar2_table(75) := 'B6BA746E06E2255AC368F303A1EC4B815B75E9EF2937D70E181C1C7C36FC3DC7EBCFBFEE6730BB0C089FD717C2E775EB4C6FFDD8BB776FE98D6F7C636F6A9211815E419706F3EB097FB0B71E3F7EBC7B6A6A6A5D08A135CDCDCDAB42E0DCDED6D676537A';
wwv_flow_imp.g_varchar2_table(76) := '0A349C30EA1C3E71E2C4AE8D1B37EE5EB468D1B9D47D391509FED9BFC5B8CB2A2F5BB94AA5D2DF178BC57F34FA7EEEB9E7EE58B264C90321F46F4F5D7547A0E78340AFA0B010D91166BB665AC035D81902FDE1545FB718EC6184FC37E90A6E548940CF07';
wwv_flow_imp.g_varchar2_table(77) := 'FBD081861547FBF194B6303AFE5AEA828625D081861643BD582CFE6028778E8E8E1E9FE9AD0FC78F1F1F3B7DFAF48BA9097312E840C38BA11E37E5AF5EBDFA9E72B91C8F84CFBDF1F1F19756AE5CB97960606041DCFB9DEB27D0810523067BA150886758';
wwv_flow_imp.g_varchar2_table(78) := 'EC2C954AF1BCF55C3A79F2E4445B5BDBEDF1FDA62EB822810E2C28B3A3F562B1B8333463B0FFFDCC23F91046E4FBDBDBDB370973AE96400716A44B82FD9F87E6CEFEFEFE9F191E1E3E34F368EDC5D79E9A9A7A4F4F4FCF770873AE85D3D62A683EE7A1C3';
wwv_flow_imp.g_varchar2_table(79) := '6B9D3E7D7A592A17BC152B56FC8F2CC36CF66FF8C08103772E59B26467A150B873E691EA8817DE3974E8D01F6FDDBAF591D0BCEC39F84F3EF9E4C0BDF7DE5B48CD5C72DA5A3E087480CBB87405FD99679EF9C6C9C9C978B399EEDB6FBFFDAEABBD61D2D8';
wwv_flow_imp.g_varchar2_table(80) := 'D8D84B070F1E3C107E7E34AC28FCC3DD77DFFD787AE88A17D2A987400FEFB1B465CB16819E31810E7015AE714BDC355F014FA003400388811E562272ED89279EE84F6F970C39280E001A804007C8B1A6A6A60BA984390974801C3B1FA412E624D00172EC';
wwv_flow_imp.g_varchar2_table(81) := 'C2850BD3A984390974807C3342675E043A408E8511BA40675E043A40BED9E4CEBC0874801CB30F9DF912E800F966933BF322D00172CC089DF912E800F9762ECD614E021D20C71CE5CE7C0974801C6B6A6A3242675E043A408ED987CE7C0974807C13E8CC';
wwv_flow_imp.g_varchar2_table(82) := '8B4007C8319BDC992F810E906F46E8CC8B4007C837F743675E043A40BE2D4E7398934007C8B10B172EDC98CADC6A6E6E6E49251912E800F9B628CD73ABB7B7B723AC78AC4D4D3222D001722C8C7E73BFC9BDB5B57549986D9F699115810E906FB9DFE44E';
wwv_flow_imp.g_varchar2_table(83) := '3E0874801C6B6A6A12E8CC8B4007C8B1E6E66681CEBC0874807C730439F322D00172ACA9A929553037810E9053F154B09E9E9E55A9097312E800F9B57DC58A1537A71AE624D001B86E070F1EDC984A3222D001726ADFBE7D6F4E65EE2D5BB6ECFDAE1607';
wwv_flow_imp.g_varchar2_table(84) := '009788C118A61DA74F9F7E29CCEB467F7FFFFF0CB31D6112EC1970F824408652F8BD7AD9D403070E6C5ABC78F1CE9E9E9ECDA9ABEE94CBE527A7A7A7FF6B6F6FEF0BA96B565F5353D370AAA930810E500531A81F7BECB1FF12CAA91062CDA1BD34D4AF5E';
wwv_flow_imp.g_varchar2_table(85) := '24A6B9B97969986EBEFDF6DBBB5B5B5B17C42D524F9F3E3DF9C20B2F0C86B03F157EF713611ADDB265CB8342BE32043A4015C44DCF61B66BA6C51C7686407F38D55C0707C501400310E800D000043A003400810E000D40A003400370943B4015C4D3D676';
wwv_flow_imp.g_varchar2_table(86) := 'EFDEFDC7A9C9EBD8B66DDBF7386D0D00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(87) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(88) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(89) := '0000000000000000000000000000000000000000807AF30DDFF07F010A4CFF1F61BE76CC0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(14556314038678893)
,p_file_name=>'icons/EiqLogo.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261218232549Z')
,p_updated_on=>wwv_flow_imp.dz('20261218232556Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000B18494441547801EC9D5D8B24D519C74F7536240A46920D194896286236246EDA68F42644E2B0B3377981403E82B0E87710B605BF83A2E895B782E0CB853BCBF8';
wwv_flow_imp.g_varchar2_table(2) := '7EE3BAABEBAA28B228ACC288BB280BBEE03A6DFDAAFB196B7ABAAAABEB9CAAEA3ACFD3EC3375EABC3EE7FFFCE69CD3D32F3B70F630053C1430803CC4B3A6CE1940468197020690977CD6D8003206BC143080BCE4B3C6069031E0A5406D80BC46B5C6D128';
wwv_flow_imp.g_varchar2_table(3) := '60004513CA6E26620075A37B34A31A40D184B29B891840DDE81ECDA8065034A1EC6622065037BA47336AFB002D90EED697370FEFB1ADCDFFDCAADD729A2C90AFF5E2CE013AB275F2EEE1D6A9137FD9DADC1A6E6D8EC757DDFB7BCCB9A7C7DA2DA7091A0D';
wwv_flow_imp.g_varchar2_table(4) := '53BD30B46B9D9899013B0188890B3003976C39371E25CEDDEDEC515181F108CDD06E98FED20DA740556C1CB4DA20686F0B3A137006293406CC02B1962A9E00359CC2B45453CFCA03CFF6959A0FB3DF90CDF1C0C0A9A4975FA5F168D82248033F6717B71E';
wwv_flow_imp.g_varchar2_table(5) := 'A6F0B0DC2EAE6935C22A0048A74E84ED737F6F8D0124DB954BCF37FB87B59C7614188F386B128BA6C66B04201C1E04DFAE9A9220EE7E396B120B62D2C44C07A13BC5D1410A4FE87EAD3F3F058809B1F1EB657FEBC1FE2CBF9CC42527FC7AB0D64D29D044';
wwv_flow_imp.g_varchar2_table(6) := '6C8202C48139B1BFE734157FEF7E890D31F2EE28D7413080268EF1F7885CEF965C4105C23E3B0B0690B3675B2B084B914BE17ED1830034597D8A9CB5FC555420D4813A08402BBEFAAC62FC3AF72909F464C71B205B7D3A67A1960349FA6427C42AE40D50';
wwv_flow_imp.g_varchar2_table(7) := '2DEFADD14A2890045885020014EE40B612AA2A7222495721DFE97A01146209F49D80B5F753C037865E000DDCE09F7EEE5BEBAE15F08DA117405D4FDEC6F75760ECC65EEF04F504683CF29FC2EAF6A0C133DF73506D80F8E484068135CCD12796B501D220';
wwv_flow_imp.g_varchar2_table(8) := 'ACCD71B10206D0628DAC468902F501BAEA0E97F46B454A14A80F901281544CD3633130805410D2DC240DA026B455D4A7015412ECEF2E5D76584915F545065001028073F5D2E70E235D504D7DB60134070180019CB583071D469ABC3955D5671940330800';
wwv_flow_imp.g_varchar2_table(9) := '0AC000CEB15B8E388C347994CD54577F6B00E5100010400118C09122D2E451461DC9B7ABB3FFAD4720000C00E11E60B8E66DF8FB1BB25BEA5037BBB11F06100C000460903E76DBED5CF6D9DA75D73929A3EECE575FEDABE39FD1BF1E6C0B4B630610E9C5';
wwv_flow_imp.g_varchar2_table(10) := '0D6FBAD9010AE979469940F4EDC58BF3AAA8CB530F10AB0F51079EE1A1DF912C3520A22E95A42D69ADA61A2000D85D7D2AC02390009A1CAAB56F65AA01DAF97A728E91154500A9729543F577972F57A91E6D1DB500B1FAB07A000F2BCAB21196AD8C3EE8';
wwv_flow_imp.g_varchar2_table(11) := '6BD9F6B1D4570B906C5D6BD7FFC26D5FB952CB68AB7D2B5309507EC53879F68CF3B1ED4B97B2C5A4E3AD2CF3A18B1F2A0192D5E7BEBFFFC385B03B6FBCD1B195615D04B1CB31D50124AB0FE01CFFD39F5D08BBF7AF7FEB32869D8EAD0E2079E60538A194';
wwv_flow_imp.g_varchar2_table(12) := 'BF3D7DD59EBE346E63AA00628BC1587D087848D3BA8DA902E8FBAFBFA9CCCC99F4707CFCD4F30E7BE4BD7717B6936D4CDB2AA40A20393C976D5F02CE3D4F3DE95EFFE8A3CC1E7AED1577DB638F38CA8A48926DACA83CD67C3500E50FCF65C17CF8CD3732';
wwv_flow_imp.g_varchar2_table(13) := '688EDE72C43DF8AF7F67469A3694712DB23E6E634573A99AAF06A02A82B0C2B0EA00CCFA0D93F7FFD08EF44D6B6B1958D4216F9EC936B6CC5639AF9F3EE5A903E88EDFAC15C6E7F467DB8565476FFE4356565627AB90FE90677A6932FA7F6A0092A0969D';
wwv_flow_imp.g_varchar2_table(14) := '55CAE0BAF0C5170B6128EB7B61E39E56D003D012EF203CF5CEF93DE1FCF8CB2F9DE4951DC0F7345272A30620E27967FA9203D722630591BF11DDFFDCB3EEF1374E67F6E8ABAF644DA42CBB29F8C118FCADA9A038BA6C550055891E2B8C8072617BDB61B4';
wwv_flow_imp.g_varchar2_table(15) := '7BEC7FFFCF5EF6206DF6A3022A009215E18EDF1EFA71E62529203A7BCF7187010E5756A79226BB4532868CB95B105B623A1F1500F93CADAE0ACE544F75171500FDE49A9FB71E581F685B77D66340150079E853BB6917D0D676D6A3A12A804E7F6A9FE5F2';
wwv_flow_imp.g_varchar2_table(16) := '60656E535500CD552070A636485500D4C55B2CBA1833F0EF42A5EEA207888F20CB536A5E28ADA4CAB4122F9C56792FD0B47A7691311893B1B3CC887F2C0F508FC4208004928FDE60B80E145CAB18EF09E2BD4055EAE6EBF05933C6636C7CC897C5968E16';
wwv_flow_imp.g_varchar2_table(17) := '2002470009245FD7229F246D3280F9D58A31191B1FF0A5C971BBEC3B4A80081881238004322FF0A23785E5EBD64DCB275D191B1FF0059FEAF6B7CAEDA20388771E1230024700457C3E8A4C9E9C51243FE475DE76870F8C8B4FF81672BC55E82B2A800892';
wwv_flow_imp.g_varchar2_table(18) := 'BCEF99C01509BCCC39A8A88FD97CD9BE38FFCC96E10B10E11B3ECE96F7F93E2A80E4A9F3BC201224390735B98DF17979C69A35195B7C9C2DEFEB7D5400F1DBCD6FBA9C416683C236369B17EA5EB6AFA231C8C7377C0C35E62AF4D32240CD4E5702B376FD';
wwv_flow_imp.g_varchar2_table(19) := '2F4B076275E21C14721B2BDBBEF2CE886FE26BBEACAFE96800AAFAEAB7AC4E21B731597DA4EF2218647BABEA6B513FAB941F0D4022AA0449EEE75D43AE4255579F797EC490171D405582222B458855A8EAEA53C5AF3ED6510910810AB10A695F7DD0512F';
wwv_flow_imp.g_varchar2_table(20) := '40D36F65E5F5AEBA076AEDAB8F6A80983C4FABB9D6D9CAF8D60EDA4A1FA4355A1F56A046E272F29DF34EBEDF90A7F5B21D55198CBAB4A12E7DD017698DA60E20BE91958013F8C1B5D7BA6B0E1FCEE2CE7654652B031EEAD288B6070EFE3A0331EBF3CA15';
wwv_flow_imp.g_varchar2_table(21) := 'B255992A803278CE9EC9024EE07F7668F23931B9721E2A8B3E80093CB4A7EE4F0FFECA910648BEED9531C8D7626A003A77F193ECEB7C092C0127F0A4315622F248F34552AC3218F71869CE3C021875F3ED4993475D20622CD21A4C054004F4DC850FB378';
wwv_flow_imp.g_varchar2_table(22) := 'B2DA10F0EC26F7833C818055069362D272E6A10E75A54CAEE451C63D633126E9D82D7A800824012590C0C36A437A9E0101E71AEA61528734461975247FF64A19F5C8674CC6261DB3450B1067110EB6041268083ED72AC1A41E26754963725F76A59E8CC5';
wwv_flow_imp.g_varchar2_table(23) := 'D8990FE9F659D6A6CF65D101C419E489975ECCCE3B1C6C09A8AC0A6D068A31D9D2F00190C4A7367D6863AC6800E2A3C4C092378288D5151200B0BAEDD9D2688FE5FDC2D7BA7DAE5ABB68002240C09237F27C0407002C441F21FDF2F12774DB68000A2D8C';
wwv_flow_imp.g_varchar2_table(24) := 'F5574D0103A89A4E56AB4081FA001D701F14F469D98A14A80F902291A29FAAC7626000CDA3C3F22A2B60005596CA2ACE53A036406FDDB56167A0798AF630CF2796B50142A7B1732F387BF45C8164E433012F80129718403EEA47D0D60BA01DB7F362041A';
wwv_flow_imp.g_varchar2_table(25) := 'A89E826F0CBD003ABF7ECC56A09EE3E71B432F80D0CECE41A820D6B76BE275FE61B601001A3F4047663A15F0068825D056A17EC2736EFDA8F72FBF3740483776B60AA143BFCC7FFB62BE41006215A233B3FE281062F561B64100A223E7C210EDECD18202';
wwv_flow_imp.g_varchar2_table(26) := 'E162150CA009D1E11C6B4145A54324A349ACC24C3F1840B8836376A04689A5AD9506C48618851C2C28403866076A54584D6B2236C101E240BDE3C6EBAB29A15EAF8809B109AD407080701047719825937BB3EE142006C4829834E1452300E1280EBFBDBE';
wwv_flow_imp.g_varchar2_table(27) := '91AE4476B0468F6E2C19110362D1D4F88D01240E4F0E6D0691E8D1DE3509FA6CABC8EFC6016260203AB7BE9138FB5B916BF221DB155AA379936349DFAD002483312926E732909291B387B7027420E034BD5D31D6ACB50A900C3E01E9E803C0C401CF1950';
wwv_flow_imp.g_varchar2_table(28) := '6E9907C0B85433B443C32EC071D34727004DC7CE2E1CF0F2402507DC1F77CDB9FF26DA2DAF479A1660D00CED32113BFCD13940B373E71302BBB6BEF1CC5BDAEDAE8D0F76F548D3B37A757DBF7200752D888DBF9C0206D0727A59ED19050CA01941EC7639';
wwv_flow_imp.g_varchar2_table(29) := '050CA0E5F48AA776A09918408184D4DA8D01A435F281E66D000512526B370690D6C8079AB701144848ADDD18405A231F68DE06502021F574B377A606D05E3DEC6E49050CA02505B3EA7B15F8010000FFFFA2A2FD44000000064944415403004E0DE76C90';
wwv_flow_imp.g_varchar2_table(30) := '4A9F6B0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24147723925437270)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700000F06494441547801EC9DDFAB1D5715C78768D11462B0A95EB0A189A114B4E562D2F445FB22253EE88BE07F6030E8FFE0A3FF8312894F7D2DF4451FACA5B4545F4C';
wwv_flow_imp.g_varchar2_table(2) := '5B09ADBE84D84014A2BD8152482DD5DAF399644DD69973E6CC9E993D7367CFFE86BBCFFEBDF65ADFBDBE7BD63E27F7DC23FBAFFEE1FF4AC220571F3852E89F10C818011120E3CD97E9452102C80BB2464004C87AFB657CC604D0E60B018540F281CC11D0';
wwv_flow_imp.g_varchar2_table(3) := '13207307C8DD7C1120770FC8DC7E11207307C8DD7C1120470F90CD1502224005850A39222002E4B8EBB2B9424004A8A05021470444801C775D365708880015142AE48040DD4611A08E88EA5921200264B5DD32B68E8008504744F5AC101001B2DA6E195B';
wwv_flow_imp.g_varchar2_table(4) := '474004A823A27A5608644480ACF655C6062220020402A561CB44400458E6BECAAA4004448040A0346C99088800CBDC575915888008100854D2C3A47C230222402334EAC801011120875D968D8D0888008DD0A823070444801C765936362220023442A38E';
wwv_flow_imp.g_varchar2_table(5) := '2520D0668308D08690FA178D8008B0E8ED95716D0888006D08A97FD10888008BDE5E19D7868008D08690FA178DC08209B0E87D9371911010012201293169222002A4B96FD23A12022240242025264D04448034F74D5A474240048804E4ACC44899600444';
wwv_flow_imp.g_varchar2_table(6) := '8060A83470890888004BDC55D9148C8008100C95062E1101116089BB2A9B8211100182A1D2C01410E8AAA308D015B148E33FBD7BB7F8F8D6AD32518E2456623A22200274042CC6701C1EE727275939866CC9E8868008D00DAFC1A3CDE1EB8244823A22D3';
wwv_flow_imp.g_varchar2_table(7) := 'D4458069702E576972FEB273F52212AC4098F847049808F06DCE7FE1ECB982E45510093C1AE397174480F1C1EABBC2270777CACBAE9F8FE3EF1D3B569028FB3E91C0A3316E59041817DF8293FFBF07EFAFAD82C3E3F8D6489936AB938B04A0307E120146';
wwv_flow_imp.g_varchar2_table(8) := 'C61847F64BEC9F79A23CF57D1BE56D24F8E4CE1DBA94464440041811DC6DCEBF7FF2B1C615210104B1013C3DEA32AC4F791C04448038386E4821EEC781AD03C7DEE5FCD5B81541186B756420CBEACAE3222002C4C5B39486C3FAB81F870E71FE72F2EA85';
wwv_flow_imp.g_varchar2_table(9) := 'B1CC5915CB1F6421B3AC6C7B515B6F044480DED06D9F88A3E2B0D68B23E3D0560FCD99C35C1B8F4C9E0656571E070111200E8E95141CD52A7B274E1438B2D5BBE6CC4586CDD3A5D89088978B00F1B02C38FDBDB8FDC74FF96AAFB297C1134097E25E3036';
wwv_flow_imp.g_varchar2_table(10) := '4E12011AA1E9D681F3FBD39FF0857775BA49D91C8D0C64590F2420595DF93004448061F855B3BDF313B610BE549D030BC842A689D153C090288AA12511602882ABF99CFEABACFAF1614BD538B0509729120C04F4FE7411E03E107D339CDF9FFE842B842D';
wwv_flow_imp.g_varchar2_table(11) := '7DE535CD4326B2AD9F30886475E5FD101001FAE156CDAA3B3FE14AD519B9806C1F0AE95DA1E1008B000330E4F4F7D371505F1FA3EC43219E00A431D6C945A6083060A7EBA7FF0051C153EBA190EE02C1D06D1D983001B6DA335963FDF4BF76E37AF1C2EB';
wwv_flow_imp.g_varchar2_table(12) := 'AF4D9258CB1B5AD7C5F7A9BC1B011160373E8DBDFEF46F1C3451C79C7499C8E468CB88003DA09CE389ABBB408F8D5C4D1101562074FDF127EECFBEFD5CF1F6C54B8792AEFCF04795EA7A47A882A2534104E80457B1F1FF7D2E7DE39B1D25C41B7EEEC489';
wwv_flow_imp.g_varchar2_table(13) := '4A184F0052D5A04210022240104CDB0771FA6FEF19B9D589F73AE829E080092C8A008140D9301FFE1CE6E96FFA9CFFEA9E15CB5FC0D753A08223A8200204C1746F90BFFCFA93F75EEFE1BC12063D7BFA74B5B89E0215144105112008A67B83FCE97FAF65';
wwv_flow_imp.g_varchar2_table(14) := '1EAF3FFDD633F35024412D4480C04DAB871643C29FCB7FFB6B71E995DF1767AF5C2E1365DA0255D918C653C01AD1936475E5BB11100176E353F5FEEFA3FF54E5BEE1CF5B0707A5C3FFF24F6F147F7EEFBD4A1E65DA20445F22F830A812BCC0426C934480';
wwv_flow_imp.g_varchar2_table(15) := '40443FFDE86EE0C8EDC370EC8B2FBDB8BDD3B54204C6BAA6A0A20F83740F0882AC1C24029430B4BFF8B0A26BF8C3C98F63DB2A67F6F68A9F7CE7B9E217DFFF41999E7FEAE98236EB672C73AC1E92D7C3A090391A531422408017F8777F9E3D7D3A60C6FA';
wwv_flow_imp.g_varchar2_table(16) := '905FFDE5CDAA0167FFF133E78B53C78F576DDF3D75AAA0CD93C0CFA906B614BC6E9EB02DD3B2EE16013A6EFFF9AF9DEC38A3588BF771F6260190C0FAB817747D0A78DD14061992BB731160373E65AF8FFFFD074F6567CB8B8FE739FD5B86AF85426D63EB';
wwv_flow_imp.g_varchar2_table(17) := 'FD5D75ABCFCFB19E10010E6F7B7C38E163ED3134FAFAA35FA9C45EFDD7EDAADCB5E075EE3A37A7F122C0C8BBED4FE5BFBFFFEF5157AB93532468875B0468C1C83B91BF64B64CDBDA7DE376FB89FECABBEF5473BBBEDBC4C4A13A2223A72402B4ECB6FF00';
wwv_flow_imp.g_varchar2_table(18) := 'CC5F325BA655DD9CCADE297FF3E6D5AAAF5E78F5E6CDAAC9CFA91A3B16BCEE1DA766335C049860ABFD87543C05208177F69B1F7C50D0E64F7F3FA78B8A7E9EBFBC779191D35811A065B7BD13F978BE65DA5A374F01FFDF272001CEFEF3DFFDB620FDFA8F';
wwv_flow_imp.g_varchar2_table(19) := '6F14B4D924C632C7EA850AA32120028C06EDBA60E2791C7BBD75B3C6AF393276B3472D632020028C816A834C1C9BDF1F86083EC6A74C1B7D3AF91BC01BA959041809D85D6221C2E5E7BF57FD223D65DA76CD51DF380888002DB8FAB74153389DBD8E5EF7';
wwv_flow_imp.g_varchar2_table(20) := '1633B3ED1601B2DDFA340C1F5B4B11606C84257FD6088800B3DE1E2937360222400BC2471E7EB81AD1F5BF275713272C781DBDEE13AA90D452224052DB256563232002C44654F2924260C604480AC7D9283BE477086663C4848A88002D601F39FAE00E20';
wwv_flow_imp.g_varchar2_table(21) := 'E76A012BC16E1160C7A6F1CBF0FEDBE0AEFEF3D68ED1F3EBE283306C989F66F3D1480468D80B1CC73B7FC3B0D935D7498A0DD8323B4567A29008B0652370181CA7DEC53735D4DB86D4F94A44927FEB72883CE66ED3115BB0897EA575044480753CCA3F80';
wwv_flow_imp.g_varchar2_table(22) := '81C358B3FFE3D4B4C57256BE2D02672521772D45AA78DDB14924D80456047098E020388A35E140FB271F2BF6DC5F62B1BE9879ACCB35A432BDD019DDB1C1DAB00D1BADAE5CDF0C57F9008E818358038E830351DF3BFE65B232F5F9C6B672E2C42FA63336';
wwv_flow_imp.g_varchar2_table(23) := '608B2D8F8DD86AF5DC733D01561E8043E018AB62F983C3E0386565F5B277FC4BABD7F9FFF80BB0D7195BB0C92CC0566CB67ACE79F604C011700873021C0587B13AF9DEB16364651A33662F1718F0E275F33A23129BB08D32099BB19D72CE296B02E00038';
wwv_flow_imp.g_varchar2_table(24) := '8239000E82A358DDE7C4D4568F7511367931F27AFCBF4D26B661A3F5613B18587D0EF9D43A644B00361E0730C0710C1CC4EABBF2B9DF032CFEDF66033662ABF581011F98593DB73C5B02B0F1B6D99CEE3886D5B7E5FB8F9FAA9A7DA851351E7281BF2960';
wwv_flow_imp.g_varchar2_table(25) := '2AB4DA527B672BE76F92CE92009CFEE62CE4179E7A9A6C6722A6862836684E615048F8637A5BEE6DE60940B2BE9CF22C09E04F7F1F0EB46DBC7F0ACC350CDA15FED4EDF3B67F7C2BADFFE754B7A56F3D3B02D44FBAB670A109D83985415DC21F6F0FB6FB';
wwv_flow_imp.g_varchar2_table(26) := 'A75A1D1B3F76A9E51911601A88FD17C6FA133064F57A18E4438F90F9638CF13A74B5A7AE4F8E7781EC08E0BFEBB3EE0021751F06F90F9E42E68E31C69FFE7DE47B7BFACC4F7D4E7604F01BE63F2DF5EDBBCAFE294018749897617FFAA333210DB9523802';
wwv_flow_imp.g_varchar2_table(27) := 'D911C0C7B9387338540F46FA53732E97E1BEE18FC7C063F3C0DA6597B223408CEDF44E73584F014E7F1FFEE8F4EFB7B322403FDC0A7FE20E7E0AF4D0C1DF3FBC2E3D44653D4504E8B9FDFEC49DFA29C0E9CF9AA6BAD7C5DA948721200284E1B475D485B3';
wwv_flow_imp.g_varchar2_table(28) := 'E7AAF6299F026BA1CF99272A1D54E88E8008D01DB36A067701FB2089139993B9EA1CA9E0D7606D9DFEC380160186E157F877843899C77C5B14D9AC612A77F96F0F3647F93A0222C03A1E9D6BFE29C0E43143212F9B8BEF124E7F303BCC24024440DF9FC4';
wwv_flow_imp.g_varchar2_table(29) := '638542843EC88EA0AE443804440007469FE2B55BFF28AEDDB8BE369530857065AD71400559C8F4225893B57D9BCADD111001BA6356CD78F9DD77369CDF3A7DB8626D7D732FCB7FE7BF48D017D107F34480075804976E7FF86181F3DF3E38A8E67CFEC4A3';
wwv_flow_imp.g_varchar2_table(30) := 'C5D1279F2CCC410957F8D6B76A40CF423DF4F9C2C993056B993848802E5657DE0D0111A01B5E45E9FC6FBF55D49DFFA1138F94921E7AE45E4E0512E0C094FB24E6FAD007E7470E6B7912A0CB0BAFBF56EA46BF5238028748807025E7329298FBE595F37B';
wwv_flow_imp.g_varchar2_table(31) := '7D70441CD2DA7802D066751C1847B67A68CE1CE6DA786422DBEAAC499BD5C9D10D1D292B8521200284E154E058841B7E3827328EE8DB28D3E69D1347C6A1E96B4B5C7819CB1C1B8B2C645ADD72DAD0C1EAE4E888AE9495DA111001DA31DA707E4E621C8F';
wwv_flow_imp.g_varchar2_table(32) := 'BC693ACEE9FB71E8B3572E1796A8DB5CCAD67EF1A5170BEAD6870C6459BD9ED3EFEF1EF48B04A010964480169CB860E250360C876B737E1BCB384E6FAB77CD6DAD9079F5B5D0594F8276E44480068CCACBEEEA6D4E2E98360467C6D1AC1E92737A338F14';
wwv_flow_imp.g_varchar2_table(33) := '321EA727B10E29648E8DB1B5AC0E0920B0D5956F2220026C6252BE9BC285B2EEFC38D896E1AD4DCC2311AA9469F576A92704656BC7E94990A055F09601AC833CEBC206BD4364686CE622400D13C2069CDF37E35038966F9B73195DD1D9EB884DD8E6DB54';
wwv_flow_imp.g_varchar2_table(34) := 'D6DF07287D80708744B840D85036DE7FE134C6A1EE5793C9D019DDBDC2D8060948BE3DE772D64F00420312A7238970C19C8110040722B7B6D4727427B42237DD4B12DCB85E60B725EBCB31CF9A004D1B4EF830B6F37FEEE8179B968FDE8E2DD8145DF002';
wwv_flow_imp.g_varchar2_table(35) := '046647806D8EC00949A20F67217C98626F599334C57AACC1D3001B49DBEC6B6ADF36B66FDBDCE665470073049CC1124E4FA20F879C62935887354953AC676B6023C96CF739ED362E973C3B02E4B2B1B2330C0111200C278D5A280222C042375666852120';
wwv_flow_imp.g_varchar2_table(36) := '0284E1A4510B456042022C1441999534022240D2DB27E5872220020C4550F393464004487AFBA4FC50044480A1086A7ED2088800536C9FD6982D0222C06CB7468A4D8180083005CA5A63B6088800B3DD1A2936050222C014286B8DD9222002CC766B96A1';
wwv_flow_imp.g_varchar2_table(37) := 'D8DCAD1001E6BE43D26F5404448051E195F0B9232002CC7D87A4DFA8088800A3C22BE17347400498FB0E49BF5111189100A3EA2DE142200A022240141825245504448054774E7A474140048802A384A48A800890EACE49EF280888005160AC0951351904';
wwv_flow_imp.g_varchar2_table(38) := '448064B64A8A8E8180083006AA92990C022240325B2545C7404004180355C94C0601112099AD4A43D1D4B4140152DB31E91B150111202A9C12961A0222406A3B267DA3222002448553C252434004486DC7A46F5404221220AA5E12260426414004980466';
wwv_flow_imp.g_varchar2_table(39) := '2D3257044480B9EE8CF49A040111601298B5C85C111001E6BA33D26B1204448018304B46B2088800C96E9D148F818008100345C94816011120D9AD93E23110100162A02819C922200224BB75F3503C752D3E030000FFFFE5AA8353000000064944415403';
wwv_flow_imp.g_varchar2_table(40) := '00C943B8DBF2E6D6970000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24147946863437270)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9D5F8F25C759C6EB4C888823994DBC8891C82ABBB24C24B01961C7BE818878B55E2EE006895BAE88B0E053782CF11D4046E18A5B24AE63AF';
wwv_flow_imp.g_varchar2_table(2) := '96A0C00D4E828C0D52B0AC585A9036CA38B122D9899CECA47F7DA6CED4A9D37DA6BB4F75FDE97A46FB6EFDAF7ADFE7EDF7A9AA3E67678F8C7E848010A816011140B5AE97E142C01811809E022150310222808A9D2FD3EB4600EB4500A020110295222002';
wwv_flow_imp.g_varchar2_table(3) := 'A8D4F1325B0880800800142442A052044400953A5E66D78D80B55E046091502A042A44400450A1D365B210B00888002C124A8540850888002A74BA4CAE1B01D77A11808B86F242A03204440095395CE60A01170111808B86F242A03204440095395CE6D6';
wwv_flow_imp.g_varchar2_table(4) := '8D806FBD08C04744652150110222808A9C2D5385808F8008C04744652150110222808A9C2D53EB46A0CB7A1140172AAA130295202002A8C4D132530874212002E842457542A01204440095385A66D68D409FF522803E64542F042A404004D0E3E467EEBF';
wwv_flow_imp.g_varchar2_table(5) := 'FE62979CDCBFF78A245F0CBA7C465D8F9BABAFAE960078281082F977EFBF71DFCAC9FD37CE9123B3BADF25C69C9F4AF2C5A0CB67D4E1532B97BEBED79239CF41AD4C70548BE138F9D2F16F9C1F5D0438C1BC32E6452B463F8B47E0D2D76B22E359801C78';
wwv_flow_imp.g_varchar2_table(6) := '3E4E2E4E784B02619F2D47FB1A4B6E23E071E6DAA9EB80BF747CC99649F7B910E0F96043404E9A93E0FAD9B9F70ACFD25C6BA69E77710480B370DC51B3C3E3C8B55353C3ACF54B4460FDEC9C9FF22C410827CDE9A0443BF6E97CB4AFB194361BF4270D6B';
wwv_flow_imp.g_varchar2_table(7) := '1F3581BF765C29DA4BCF7210383FE5193B6988002947EF7E4D8FFA9BF26FB1817FA4A0CFDF598BD270FDEE0012407236ED2ADD8EAEEA9063BB023F47AFD4A8D32511946A7D710400E31E69C72FF5795BA8DE975783D20C3C2A4561BBEBF362AF149DA567';
wwv_flow_imp.g_varchar2_table(8) := '6D084004F75E29C9EA220840BB7E498F54EDBA42026F9CF3CCA64662C8FAD913C01A48EE5A43CC511F21900B021041FEA781AC0940C19FCBC32C3DA621903F09644B000AFE698F9C46E58640DE2490250128F8737B88A5CF6108C42781A1FA6647000AFE';
wwv_flow_imp.g_varchar2_table(9) := 'A1AE53BFB210C89304B22200057F598FB4B41D8B407E2490150198F6DFDA8F0555FD854049089C9FF29D965C34CE8600D6BB7F2EB0480F21301F022BB37A65BED98D1933771604B00E7E7DD63FC671EA5B2E022B635E5C3FF3E96DC882008C8EFEE99F04';
wwv_flow_imp.g_varchar2_table(10) := '691019813CAE02C9092017268CEC7D2D2704CC2A83AB4052025807BF8EFE8A853A1158355781D02F04C722999400C62AABFE42606908AC129F0292118076FFA53DCAB2670A02ABC4A780640430052C8D11024B446095F01490900074F75FE2C32C9BC623';
wwv_flow_imp.g_varchar2_table(11) := 'B06A4E01E347ED8E9852938400D6C7FF29EA6A8C10582602A95E062621007DEEBFCC8758564D476095E81A109D005231DD74D768A410981F8155730D48111BD109E0C81C7D757E38B58210280F81436263AAB5D109E0DC9CBF3855598D13024B4620456C';
wwv_flow_imp.g_varchar2_table(12) := '4427008E3A4B76A26C1302531148111B5109406FFFA73E1A1A570B02B1DF034425805A9C283B85C0540456133E0D98BA16E3A212408A3B0E464A848010E846202A01AC9A8F3ABAD550AD10100220103B46A21140ECBB0D604A84408908C48C95680490E2';
wwv_flow_imp.g_varchar2_table(13) := '33CE129D2F9D85C018040EED1B8D000E5554E385402D08C4DC2CA311805E00D6F2F8CACE431188192BD108E05050345E080881F008442380D86F37C343A51985405E0884D0261A018450567308811A1088B9598A006A78A264A310E841200A01C4FC5CB3';
wwv_flow_imp.g_varchar2_table(14) := 'C74E550B81A2108815335108A028E4A5AC10280081502A8A004221A9798440810888000A749A541602A1101001844252F308810211100114E834A95C370221AD8F420031BFDB1C121CCD25045221102B66A210402A10B56E3F029F9C7D603EFEDEF75A21';
wwv_flow_imp.g_varchar2_table(15) := 'DFDF532D4B464004B064EFF6D846C0FFFCEC879B56F2D46D2A94A90601114035AE5E1B4AA013F0EBD2E5DFD4D17659A35C8E0884D64904101AD18CE723C009F43E1569A34F5FBBEA9787800860793EEDB488C026C0DDC6BBCF3E6710B78E3EF475EB945F';
wwv_flow_imp.g_varchar2_table(16) := '2E022280E5FA766319014D606F2A9A0C817FFCF8E30621DF546DFED097319B0A65168B800860B1AE5D1B462013D0EB9231C7D7AFB7BB3E81BFA96B88402460D1C8379D433311C01CA86632A71FFCA875F7E967DA5D9FBC2B10C29FFFE1575B82B0F510C7';
wwv_flow_imp.g_varchar2_table(17) := 'A38F3EB245A50B444004B040A76212814B0093B7E2EFF2B6DE4D4FBE78D32D9A9F3D7860986BAB5285C5202002588C2BB70DF9E4830FB62A087E76F9ADCA8E027DE8EB36F973B96DCA978D8008A06CFF756AEFEFDA274F3ED579ECEF1CDC5442028C69B2';
wwv_flow_imp.g_varchar2_table(18) := 'ED1F4E00CCD916F4571204E65A54043017B289E6E5DE4FC0DAE509E4931B5FB0C5C12963186B07302773DBB2D26520200258861F5B2B0850F7DE4F0013C86DE384BF18CBA7067628734304B6ACB47C044400E5FB70630101BA29341902B8490EFAD37E6A';
wwv_flow_imp.g_varchar2_table(19) := 'D07C746827D155C022B18C5404B00C3F1A767FD714FF459EDB3636DFF5C9C0D839D47F3A02738E1401CC896EA4B9097E77F7E7E8CF8BBC50CB331773DAF9B806B0A62D2B2D17011140B9BEDB68EE077F88A3FF66F28B0C73EA7DC005180B4A4400853BD3';
wwv_flow_imp.g_varchar2_table(20) := 'DF8909D4B94CF2AF02FA7EC05C48C79B5704100FEBE02B11FCFEEE1F7C1167C2AEAB00D701A78BB28111987B3A11C0DC08CF38BF1BFC1CCFE7DCFDAD19ACC15AB6AC538045A2CC540450A6DF76DEFA1F5FFB7C344BDCAB0027004E22D116D74241111001';
wwv_flow_imp.g_varchar2_table(21) := '048533DE64EEEECF1B7A76E658AB7315704F01AE2EB174D03A6110100184C131EA2CFE8EFBF0C31F99D7DF793BAAF806FB3AF9ED2A8F4720C60811400C9403AFE1EFB80FCFCE4C0A71CD4227AE036E9DF2F9232002C8DF475B1AE6BCD3EA85E096AB8A28';
wwv_flow_imp.g_varchar2_table(22) := '88008A70D3A592ECB4B6F4C2AD5BE6AF7FFF2BC9C5EAA3138045A29C5404508EAF76DEFCBF76E78FCCCBBFFD3B49E5F9DF38DE425024B005C7E442AC81228058480758E7D1C797BF9F8F9D3FC094074FF1DCF5EB8693889D48D7008B4419A908A00C3FB5';
wwv_flow_imp.g_varchar2_table(23) := 'BF972FD7DDF5AF7EEFCB1B14D111D954289335022280ACDD73A9DC2F3EFEE965A1C971F46F922CFEE81490851B2629210298045BFC41EECBBF5C8EFF2E0AFE29C06D537E1C02317B8B0062A23D712DFFA3BF50BBFF77CECE266AB43B8C53805BAB6B808B';
wwv_flow_imp.g_varchar2_table(24) := '46BE791140BEBEE9D4ECD0DD9FA07FF9DE37CCB35F7FCD7CED9FFFA94DC953F7DAFFFC77E79A432BF532702852F9F41301E4E38B5E4DDCE37F6FA7010D043841FF1FDFFFFE4E6FEAFEF6DFBF65E8B3D338B042D780814065D44D04909133BA54F18FD253';
wwv_flow_imp.g_varchar2_table(25) := '8FFFECF20478D71A6E1D7D380DB87553F3BEEE53E7A9695C6C5B4500B1111FB99EFBF6DF3D628F99C6DFD59F3C3E367FF9075F317FF3C77FD2CA9DA79F31D4D939390DF8636CDBBE94F7002FDCBAB5E9E2EABEA954262B04440059B9635719F7CB3FCFFF';
wwv_flow_imp.g_varchar2_table(26) := 'E68DDD0E57D470E76757B7DD08F6BFF8F2F3E6E6B56BB6CADCBE79D350479BAD640C636D794AEAEA3E65BCC6CC8F8008607E8C0F5AC13D46FB5FBB1D32F19B3F78B8D58D60DFAA700AB4B92781BFFBCF6F3BADC3B27A0F300CA75C7A890072F144871E6E';
wwv_flow_imp.g_varchar2_table(27) := 'F0D3CC119B748CBCF9FF0F36DDDD1D7E53E965EE3CF55B5ECDB8A2AFA36FC3B8D9EAEA9DC25A11400AD407AEE9DEA15FB8756BE0A8ED6EDCE76DCD939FFB9CCD0E4ADDB183065C749AAAEBC57025111110014404FB90A5A6DCFF596F6C30BEF7E31F332C';
wwv_flow_imp.g_varchar2_table(28) := '98E81F0705837296894400B3C01A66D2D02FD1EEBDFBBFA3149BFAA5A3A964354A39750E82800820088CF34C12E2FEECBE947BEFE143F3FE871FF62A4BDBBD77DEEE6D1FDAE0BEAC0C61C3D0754BEE974A7711402AE447AEEB06D598A1BC9473AF017FFF';
wwv_flow_imp.g_varchar2_table(29) := '6FDF32F7DF7F7F678A36F8BD13C2D42F1DF9938B047C44F2298B00F2F1C596267ED010C85B1D4614DC5300C3D8E521012BFFF0ED370DC4C009817664EAF19FB187E8CA78493C044400F1B04EB61201E907342460C50D7C94A46FA8DD9FF924F9222002C8';
wwv_flow_imp.g_varchar2_table(30) := 'D737413523A009EC7D937255F8FA9FFE59FB3B06F7F51BD2C65C43FAA98F3129311001A4447FCFDA21BE03E04F0F097CF76B2F6F7E8B30418A400C043EBF6494D3823FEED0B26BCBA173697C5804440061F12C6236880021E011F273047E116054AEA408';
wwv_flow_imp.g_varchar2_table(31) := 'A0F20740E6D78D8008A000FFEB8B35053869A28AA9878900527B60C0FAEE3FE819D03D8B2E22AD2CDC70A51222802B215287290894485A53EC2C7D8C08A0740F4A7F21700002228003C09B73E8A71EFBCC9CD36BEE0C10C8410511400E5E58B80E22B37C';
wwv_flow_imp.g_varchar2_table(32) := '1D2C02C8D7371BCDA6FE628ECD04093225EA9C00A6E44B8A0092BB400A088174088800D261BF7765FF37E91CFA1B7AF72E16B8D1D7D5B725F072454E978BD222805C3CE1E8F1B3070F8CFFCF819DE6ECB3FE6F22C6166CCA5EF10A15140164E674028580';
wwv_flow_imp.g_varchar2_table(33) := 'F1D5F283CA6F9F5266A746A68C1D3B069BB06DEC38F59F170111C0BCF88E9A9D002150BA0685FE620DFFF30FFF4F202212E842BC8E3A1140267EF683FFF8FA7573F7D9E7A26817FA74C1FF2A64153F79F229832DB60CC161AB2DD798E664B30820036F10';
wwv_flow_imp.g_varchar2_table(34) := '100486558580B9FBF433B6D8A6A57EAC767CEDD70CB660536B48F317B6627393D59FC4088800123B80402020AC1A040A0143F9F8F1C7493612EBA8BE59704286AB853BCCDA804DD866DBB019DB6D59691A04440069706F5725000884B6D0FC458010284D';
wwv_flow_imp.g_varchar2_table(35) := '76F3873A5B98F27FF5D9B129525777D6C736B70EDBC18036491A0444006970379F9C7DB0F5511F814180F8EA1C5FFBBC5F9575D97D59D9A53B3662AB35A23612B076E7928A00127882E0FFF9D90F372B131004C6A6C2C97087B6C512DE03B83ABABA5B1B';
wwv_flow_imp.g_varchar2_table(36) := '48B1159BC9239000989097C44540041017EF76E71F1AFCA866EFD0E4919CDF03F4DDFFD1DB179F04C04424E0A3347F5904303FC65B2BF0A0DB0A764102C196FB52FAD9B652DE03F0F19FD5B92FC576D736179BBE31AA0F8B8008202C9E7B67F377B8932F';
wwv_flow_imp.g_varchar2_table(37) := 'DEDCDBDF36BAFDDC23B66DCF25753FFF1FAA936B1B6396FC5210FB72131140448FB83B1C3BA47FBCEF53C5EF97E335C03FFE9FDCF8429F395BF5D80616B692F701882D2B9D170111C0BCF86E66DFD9FD0706889DC03D2AE77E0D7003DAEABF2F1D4A16FB';
wwv_flow_imp.g_varchar2_table(38) := 'E650DB34044400D3701B3DEAD1C71F6DC68C0D1006BA4765AE01B99D02DCE37FDFDB7FECE81397E0F4CF87FB500A5F2F02088F69E78C871E6B392ABB4192D329C03FFEA36B27087B2A5D823B14AB3DCB246BCA7561114004CFF80FF4D423AF1B249C0222';
wwv_flow_imp.g_varchar2_table(39) := 'A83E680977F79F72BA61119F347CCCE823098F8008203CA6B3CD4890B8A7007FE79D6DE13D13FB3A4C25B73D4BA8694604440033826BA776FF775C37806DFB98D4FD7AADFBB5DB317384EC1B62F7B7FA1C8A8D9D47E970044400C3B1CAA2A7BBC3720DF0';
wwv_flow_imp.g_varchar2_table(40) := '77E0984AFA6BBBBA1DAA874B9A87CE957A7CCEEB8B0072F64E8F6EEE4EE9EEC03DDD67AB76D79E7AF79F4D394D3C080111C02098F2EAC457685D8DFC9DD86D9B2BEFAF1972F79F4B67CDBB8B8008601793226ADC1D979D38F6F70258D302E5EA62EB9496';
wwv_flow_imp.g_varchar2_table(41) := '818008A00C3FED68C98EEB5E05627E2FC0DDFDD1015D761454458B40EE7F890072F7D01EFDFCEF05C4380510FCEEEEEF7E2AB1475535658A80082053C70C51CBFF5E00BFE27BC8B843FAB8C1CFD15FBBFF2168A61F2B0248EF838334F077E097EF7DE3A0';
wwv_flow_imp.g_varchar2_table(42) := 'F9F60D66F7DFD7AEB6F210100194E7B38DC66F3DF83FF3D67BEF6ECA64F86EC01C570182DF63932B32000007C249444154DDFD598BB5D181BC641781126A44002578A94347028F00EC68325C054293801FFC765D7440175B565A16022280B2FCD56AFBFA';
wwv_flow_imp.g_varchar2_table(43) := '3B6FEFECFCBF72FDD7DB36FB57C84F05FC6BC5AFDEB86197695391400B43917F89000A731BC1FFF0EC6CA3F5D1673F6B08C84F5F7FA24D6D0357013F706DDB9894A33F73D931108D5D93D4D64302E866CB4ACB40400450869FCCC39FFCC4FCE3BF7ED374';
wwv_flow_imp.g_varchar2_table(44) := '05BF0D445202D49A44E012C0B63C3665AC7BF4676E888679580BE221A58CA05BAB63A32BE59AA514DB450005788AE07FFDBBDFD9D294602400B72A9B0201EA0625014C20374DA3FE3086B17610EB31B72DDB141D68B3655274D57B0190C85F440099FB88';
wwv_flow_imp.g_varchar2_table(45) := '4022A05C3509B8AE60B47D08CA2E1220A8ADB8FF9498BCAD27E5EAE0063FF3EE5B8F3674A29F15AE04E86ECB4AF344400490A75F5AAD082002A92D5CFC45A0117017C5DEE4D34F3CB1D54640BBC2F5C07620DFD7461F0885749FA013BAB97DD01D1BDC3A';
wwv_flow_imp.g_varchar2_table(46) := 'E5F342400490973F36DAF0428D00DA5434190291406BB257FEE104F0D897BE6448AFECDCD381B1AC49DAD365AB1ADDE8EF5662436D24E0DA9F7B5E0490A187087E5EA859D50840028BD4D60D4D19C7CE8C30DE8A3BDED6D994BE8C43A873FB5E95A7BF3F';
wwv_flow_imp.g_varchar2_table(47) := '0E12C0A6ABC6AA3D3E022280F898F7AEC8CBBEF62D7AC7C77C0456EFC02B1AD8991102D30A416E871D3DB6FE28D1B6D1F790F518CB5CA4760D08ADB54D9F105848B248450059B8C1B41FF375BDEC2390325171B41AE8EE120D1360A3AE04209187880012';
wwv_flow_imp.g_varchar2_table(48) := 'FA811D1FE1784C60B8AA1038ECC46E5D89796CC0165777AE04900082FD6E5BE9F9D2F4170144F6983D0A731C26E811EA5C35081802C7AD2B398F2DD8E4DAD092C07BEF1AEC070BC4C7C1EDAFFC3C088800E6C1756BD64F3DF699AD725F813B33C76602A6';
wwv_flow_imp.g_varchar2_table(49) := 'AF4FA9F5D8C4A7123E11946ACF52F4160144F02481DDB70C6D08818F90EFEB1BB27E2829855C93B920024800A1DC256040BFAE36D5854540041016CFDED9D8FD087057DC3A1EFADEC13334B01EEB23B1838DF510D6465C4C6C7E0693679FB2C405A210C0';
wwv_flow_imp.g_varchar2_table(50) := '23F3E89B2582135A6782CE95D0F3973A9F8B09F952ED08A977AC988942002181D15C42400884434004100E4BCD24048A434004509CCBA4708E0894AA9308A054CF496F21100001114000103585102815812804F0F6EDBBFF522A40D25B08A4402056CC44';
wwv_flow_imp.g_varchar2_table(51) := '218014006A4D21100B8192D7894600E7C6E81460F42304F242201A01E465B6B41102F9221073B31401E4FB1C483321303B02D108606556BA02CCEE4E2D101B8139D65B458C95680410EBBBCD733844730A81A522108D00960AA0EC1202A11188B9594623';
wwv_flow_imp.g_varchar2_table(52) := '80589F6B867686E61302B11188192BD108001063BEDD643D891098138139E68E1D235109600EC034A710581202315F00825B54023837E7AFB2A8440808813C10884A0031EF3679C02B2D84C03804DEBA7D27EA261995008022F61D8735254220340273CC';
wwv_flow_imp.g_varchar2_table(53) := '972236A21340EC3BCE1C8ED29C42600E0452C446740278A45F103AC7B3A3391780408AD8884E00BC074871D459C0F32113168E00B111DBC4E8048081FA34001424A522308FDEABD379E6DD3F6B120248C174FB6150AB10488B40ECB7FFD6DA2404C0E2BA';
wwv_flow_imp.g_varchar2_table(54) := '068082440880409ADD9F95131280BE1484032442202502C908806B804E01295DAFB5A720107ECCEA34D5F11F5B9211008B9FEBABC1C0201102C910484A003A0524F3BB16CE0281B4BB3F1024250014D029001424352290F2E86FF14E4E009C028C49F716';
wwv_flow_imp.g_varchar2_table(55) := 'D4E847080C44206CB73C9EF9E40400A830A15E088284A40E04D21FFD2DCE591000CAE82A000A921A1060C3CBC5CE6C084057815C1E09E9312F02791CFDAD8DD910000AAD99312F80D04B2204C22090CFD1DFDA931501A09448001424CB4320BFE007E3EC';
wwv_flow_imp.g_varchar2_table(56) := '0800A54402A020590E0279063FF8664900282612000549F908E41BFC609B2D01A09C48001424A91198BE7EDEC18F5D5913000A8A044041521E02F9073F98664F00280909BC75FBA595D137068D7EF246802FB43D32E7B77966F3D674AD5D1104B056D598';
wwv_flow_imp.g_varchar2_table(57) := '35A8AB535B562A04F2426075FA5FB75FBABDFE4E4B5E9AF569531401600424A0D3004848622030648DD2767DD7A6E208C02A0F1198F64AA01381D14F12046CE097B6EBBB60154B0018010920464460F4130F812504BE45AB6802B04640026BD18B428B89';
wwv_flow_imp.g_varchar2_table(58) := 'D2B008D8A0E7FA59F28EEFA3B20802708DB244C09B58D39C0C709CD18F109880C0FAD9599DF22C2D29E85D28164700D638DEC44206380ED6360D19206BA71AFD08811D04783610029E6766FDECDC79956769A7F3422A164B00BE7F200364EDD4975638D9';
wwv_flow_imp.g_varchar2_table(59) := '38A480E38D7E168F007EB6621AFFF31C2036E0793E961CF0C6FBA986003CBB0D4E8610109C8EF01058E1A1E812D33C34123E79C953BA7C469DF52B7EB682EF790E1053E94FB5047095BF7928BA84874672E7D55C31E8F2197557F9DB6FAFA52C02A8C5D3';
wwv_flow_imp.g_varchar2_table(60) := 'B2530874202002E800455542A016044400B5785A760A810E0444001DA0A8AA6E046AB25E045093B765AB10F01010017880A828046A4240045093B765AB10F01010017880A8583702B5592F02A8CDE3B25708380888001C30941502B5212002A8CDE3B257';
wwv_flow_imp.g_varchar2_table(61) := '08380888001C3094AD1B811AAD1701D4E875D92C042E1010015C00A14408D4888008A046AFCB662170818008E0020825752350ABF522805A3D2FBB8540838008A001417F8440AD0888006AF5BCEC16020D0222800604FDA91B819AAD1701D4EC7DD95E3D';
wwv_flow_imp.g_varchar2_table(62) := '022280EA1F010150330222809ABD2FDBAB47400450FD23503700B55BFF4B000000FFFF2954D50A00000006494441540300B3757697FC91F8360000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24148275725437271)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000001BA494441547801EC94CF4B025110C7A7C5C81F99E22A058575A9C88384FD057608BA75EE0FE85FE95F8884A05BB74EDD8AFE01131134258C100B0CD62C443425';
wwv_flow_imp.g_varchar2_table(2) := 'F3FBE42D6B07F7BDB7072156987DF3669E339F37BB335AF2FE76384BD168C63F17C0AD805B014715E81B4D8238E9646500244E84C2948EC71D412801F0E4C9B5555A0E0609203F9D8E52219400625E2F4B56A8BF12049B7EB389455AA40170FBA3F50DBA';
wwv_flow_imp.g_varchar2_table(3) := '4CEF4F48E6E09054AA200D802B9EEC24B0D0693EC7049B94AED36E6011AA944803EC45A32C41CE30C8E876993083E2431A20A58F0170E3AD51171C6F6E9BA9B9CF340828D200D9B7BA1916AF0220A641419102C007382D07E0ECCEFCFDBF300002A3DF7B';
wwv_flow_imp.g_varchar2_table(4) := '9AC78C81EF00C20DF0E18C4C370803AC8443C4064F6889AC4979F2F3C712F3E34C64C8ADF6AB30406438C7A261F25D3F57996E7DF4E6C67ED8620BE34105DD4E8401AC816AED36E1C6DC06FDA65CE25BA9551A00A3B7F2DDA54CA54C67F907CABE3798DE';
wwv_flow_imp.g_varchar2_table(5) := 'F2F9CCB12C43200CD0F8FCA0BB6A959E3C1A697E3FCDEB112A0C0674517B613A6CF05D158B84B3A210C2005FA351DB0AF827E22229C46A0418CE5A6DD374618069419CF85C00B702FFBF02761DF20B0000FFFF316FF951000000064944415403008DD5E4';
wwv_flow_imp.g_varchar2_table(6) := '4119DAB5BD0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24147376619437267)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDD5DAB6CC9791FF04689492C90C7D6049F241696501C43223144967CE3F82618E522B909E41B4444C4DF2197F90E3613942B8121C4E09BE4';
wwv_flow_imp.g_varchar2_table(2) := 'C28E30368E2F625932C692C01142828941C1334831CC48C852B2FF7B4E9FE9D3BBBBABBA7BBD54ADFA0D67EDEE5EAB56553DBF5A743DEB65EF79DF6BBFFBDFFF9F858163C031E018700C3806C63A06DEB7F31F0102040810203098C06E2701186EC8054C';
wwv_flow_imp.g_varchar2_table(3) := '800001020424008E010204081020309C40027605200A1602040810203098800460B001172E010204088C2EF06EFC1280771DFC24408000010243094800861A6EC112204080C0E802FBF825007B09AF040810204060200109C040832D5402040810185DE0';
wwv_flow_imp.g_varchar2_table(4) := 'BDF82500EF5978478000010204861190000C33D4022540800081D1050EE397001C6A784F8000010204061190000C32D0C22440800081D1055E8E5F02F0B2874F040810204060080109C010C32C4802040810185DE0387E09C0B188CF0408102040600001';
wwv_flow_imp.g_varchar2_table(5) := '09C000832C4402040810185DE069FC1280A726D6102040800081CD0B4800363FC4022440800081D1054EC52F0138A5621D0102040810D8B8800460E3032C3C02040810185DE074FC1280D32ED61220408000814D0B4800363DBC822340800081D105CEC5';
wwv_flow_imp.g_varchar2_table(6) := '2F013827633D0102040810D8B0800460C3832B3402040810185DE07CFC1280F336B6102040800081CD0A4800363BB4022340800081D1052EC52F01B8A4631B0102040810D8A8800460A3032B2C02040810185DE072FC1280CB3EB61220408000814D0A48';
wwv_flow_imp.g_varchar2_table(7) := '003639AC822240800081D1054AF14B004A42B61320408000810D0A48003638A8422240800081D105CAF14B00CA464A102040800081CD0948003637A4022240800081D1056AE29700D4282943800001020436262001D8D8800A87000102044617A88B5F02';
wwv_flow_imp.g_varchar2_table(8) := '50E7A4140102040810D89480046053C3291802040810185DA0367E0940AD9472040810204060430212800D0DA65008102040607481FAF82500F5564A122040800081CD084800363394022140800081D105AE895F02708D96B2040810204060230212808D';
wwv_flow_imp.g_varchar2_table(9) := '0CA43008102040607481EBE297005CE7A5340102040810D88480046013C3280802040810185DE0DAF82500D78A294F800001020436202001D8C0200A81000102044617B83E7E09C0F566F6204080000102DD0B4800BA1F420110204080C0E802B7C42F01';
wwv_flow_imp.g_varchar2_table(10) := 'B845CD3E0408102040A073010940E703A8FB0408102030BAC06DF14B006E73B3170102040810E85A4002D0F5F0E93C010204088C2E706BFC12805BE5EC4780000102043A169000743C78BA4E80000102A30BDC1EBF04E0763B7B1220408000816E052400';
wwv_flow_imp.g_varchar2_table(11) := 'DD0E9D8E13204080C0E802F7C42F01B847CFBE0408102040A053010940A703A7DB0408102030BAC07DF14B00EEF3B3370102040810E8524002D0E5B0E934010204088C2E706FFC12807B05ED4F80000102043A149000743868BA4C80000102A30BDC1FBF';
wwv_flow_imp.g_varchar2_table(12) := '04E07E4335102040800081EE042400DD0D990E13204080C0E80253C42F019842511D0408102040A0330109406703A6BB0408102030BAC034F14B00A671540B0102040810E84A4002D0D570E92C010204088C2E3055FC1280A924D54380000102043A1290';
wwv_flow_imp.g_varchar2_table(13) := '00743458BA4A80000102A30B4C17BF04603A4B351120408000816E042400DD0C958E12204080C0E80253C62F019852535D0408102040A0130109402703A59B0408102030BAC0B4F14B00A6F5541B0102040810E8424002D0C530E924010204088C2E3075';
wwv_flow_imp.g_varchar2_table(14) := 'FC1280A945D54780000102043A109000743048BA4880000102A30B4C1FBF04607A5335122040800081E6052400CD0F910E12204080C0E80273C42F019843559D0408102040A071010940E303A47B0408102030BAC03CF14B00E671552B0102040810685A';
wwv_flow_imp.g_varchar2_table(15) := '4002D0F4F0E81C010204088C2E3057FC1280B964D54B80000102041A169000343C38BA4680000102A30BCC17BF04603E5B3513204080008166052400CD0E8D8E11204080C0E80273C62F01985357DD0408102040A051010940A303A35B0408102030BAC0';
wwv_flow_imp.g_varchar2_table(16) := 'BCF14B00E6F5553B010204081068524002D0E4B0E814010204088C2E3077FC1280B985D54F80000102041A149000343828BA4480000102A30BCC1FBF04607E632D102040800081E6042400CD0D890E11204080C0E8024BC42F015842591B0408102040A0';
wwv_flow_imp.g_varchar2_table(17) := '310109406303A23B0408102030BAC032F14B009671D60A0102040810684A4002D0D470E80C010204088C2EB054FC1280A5A4B54380000102041A129000343418BA4280000102A30B2C17BF0460396B2D11204080008166042400CD0C858E10204080C0E8';
wwv_flow_imp.g_varchar2_table(18) := '024BC62F0158525B5B0408102040A0110109402303A11B0408102030BAC0B2F14B0096F5D61A010204081068424002D0C430E804010204088C2EB074FC1280A5C5B54780000102041A109000343008BA4080000102A30B2C1FBF046079732D1220408000';
wwv_flow_imp.g_varchar2_table(19) := '81D5052400AB0F810E10204080C0E8026BC42F0158435D9B040810204060650109C0CA03A07902040810185D609DF82500EBB86B950001020408AC2A200158955FE30408102030BAC05AF14B00D692D72E010204081058514002B022BEA6091020406074';
wwv_flow_imp.g_varchar2_table(20) := '81F5E29700AC67AF650204081020B09A800460357A0D13204080C0E8026BC62F0158535FDB040810204060250109C04AF09A2540800081D105D68D5F02B0AEBFD60910204080C02A02128055D8354A80000102A30BAC1DBF0460ED11D03E8185057EF4F6';
wwv_flow_imp.g_varchar2_table(21) := 'DBBBEFBFF1C6EE9D3FFFF3C7E5076FBEB5700F344780400B0212801646411F082C24B09FFCF3BA6FF2AFDFFCCBC744E070DD7E9B570204E61258BF5E09C0FA63A007041611C8997ECEFCCF35966D29736EBBF504086C4B4002B0ADF1140D81930299D873';
wwv_flow_imp.g_varchar2_table(22) := 'A67F72E3C1CA9449D98355DE12203083400B554A005A18057D2030A34026F44CECB54DA46CF6A92DAF1C01027D0A4800FA1C37BD26502590893C137A55E18342D927FB1EACF2960081C904DAA84802D0C638E80581C90532816722BFB5E2EC9B3A6EDDDF';
wwv_flow_imp.g_varchar2_table(23) := '7E0408B42D2001687B7CF48EC04D0299B83381DFB4F3C14EA923751DACF29600813B055AD95D02D0CA48E807818904326167E29EA8BA5DEA4A9D53D5A71E0204DA109000B4310E7A416012814CD499B06B2A7BF6EAABBB2C35655367EAAE29AB0C010297';
wwv_flow_imp.g_varchar2_table(24) := '04DAD9260168672CF484C05D0299A03351D7549289FFD31FFBF82E4BDED7EC93BAD3464D59650810685F4002D0FE18E92181A24026E64CD0C5820F0532E167E27F78FBF82FEFB3EEF143E147DA485B85623613207046A0A5D512809646435F08DC209009';
wwv_flow_imp.g_varchar2_table(25) := '391373CDAE99E833E11F97CDBA6C3B5E7FEA73DA4A9BA7B6594780403F0212807EC64A4F093C11C8449C09F9C986132B32C167A23FB1E97155B6A5CCE387C28FB499B60BC56C2640E02581B63E4800DA1A0FBD21502D9009381371CD0E99D833C197CAA6';
wwv_flow_imp.g_varchar2_table(26) := '4CCA96CA657BDA4E1FF2DE4280407F021280FEC64C8F09EC32F16602AEA1C8849E89BDA66CCAA46CF6C9FBD2923EA42FA572B61320B0DBB5662001686D44F487404120136E26DE42B1C7CD99C833A13F7EB8E247F6C9BE35BBA42FE9534D596508106847';
wwv_flow_imp.g_varchar2_table(27) := '4002D0CE58E80981A2C08FDE7EFBF10FF3140B3E14C8049E89FCE1ED4DFFB2EF6B1FFDB9AA7D9304A46F5585152230A4407B414B00DA1B133D2270522013ECF7DF78E3E4B6E39599B833811FAFBFF6F36B1FFA995DEAAAD92F7D4B1F6BCA2A4380C0FA02';
wwv_flow_imp.g_varchar2_table(28) := '1280F5C7400F0854096482AD2998093B13774DD99A32A92B75D6944D1F25013552CA8C26D062BC12801647459F081C0964623D5A75F2632EFB67C23EB9F18E95A93375D754F183B7DEAA29A60C01022B0B4800561E00CD13280964F2AF39ABCE043DC565';
wwv_flow_imp.g_varchar2_table(29) := 'FF73FD49DD69E3DCF6FDFAF4357DDE7FF64A80409B02128036C745AF083C0AE4E9FA4CA88F1F0A3F5EFBD90F174ADCBFB9B68DF4397DBFBF4535102030978004602E59F512B8532013689EAEAFA9E6D39FF885DDB30F7CA0A6E85D65D246DAAAA9247D4F';
wwv_flow_imp.g_varchar2_table(30) := '0C35659521B0658156639300B43A32FA35B44026CE4CA0350879402F13734DD929CAA4ADB459535762C8D5809AB2CA1020B0AC800460596FAD11A812C8C459533013711ED0AB293B6599B499B66BEACCF30092801A2965B629D06E54128076C746CF0615';
wwv_flow_imp.g_varchar2_table(31) := 'C88459137A26E04CC43565E72893B6D3879ABAFD66408D923204961590002CEBAD3502170572E9BFE66C39136F26E08B952DB0317DA8FDCD80C4B640973441A02981963B2301687974F46D28814C903597FE33E166E26D05A7F6D703135B626CA5DFFA41';
wwv_flow_imp.g_varchar2_table(32) := '60740109C0E84780F89B10C8C49809B2A63399706BCA2D59A6F6D7031363CD158E25FBAE2D02F309B45DB304A0EDF1D1BB41043231D6845AFB2B7835754D5926BF1950DBB7DA671CA6EC9FBA0810782A2001786A620D81450572F65FD360EEFB67A2AD29';
wwv_flow_imp.g_varchar2_table(33) := 'BB4699F42D7DAC695B1250A3A44CEF02ADF75F02D0FA08E9DFA60532F9D79CFD67626DE9BEFFB941491FD3D773DBF7EB731B20B1EF3F7B254060790109C0F2E65A24F0289049B066F26FEDA1BFC7CE5FF89124207DBE50E47153628FC1E3073F086C4EA0';
wwv_flow_imp.g_varchar2_table(34) := 'FD802400ED8F911E6E54A0F63278ED03762D31D5F6D9DF076869D4F465340109C068232EDE26046A2F7FE7727AEEAD37D1E92B3A913EA7EFA55D7205A0D6A25497ED045A12E8A12F12801E46491F372590092F97BF4B416502CDE5F452B956B7A7EF6E05';
wwv_flow_imp.g_varchar2_table(35) := 'B43A3AFA4560B79300380A082C2C5033F9A74B9940F3DAF352FB370B6A6F87F46CA1EF2309F411AB04A08F71D2CB8D08E4ECBF26949CFDD794EBA18CBF0FD0C328E9E38802128011475DCCAB0864F2AF39FBCFE4BF85B3FF3DF235CF03E49980FD7E5E09';
wwv_flow_imp.g_varchar2_table(36) := 'F42AD04BBF2500BD8C947E762F5033F9E79EF99626FFFDA025A6C4B6FF7CEED5AD807332D613985E400230BDA91A093C11C8D9FF93952756D4DE333FB16BF3AB6A7F355012D0FC50EAE045817E364A00FA192B3DED5420937FCDD97F2EFD771A6255B773';
wwv_flow_imp.g_varchar2_table(37) := '2BA0E67980DC06C85255A9420408DC2C2001B899CE8E04EA046A27FF5C26AFABB1DF524902DC0AE877FCF4BC2CD0530909404FA3A5AFDD09E4ECBFA6D3234CFE7B87DADB1CB576FB7ABD1220709D8004E03A2FA509540BE43276EDD97F75A51B295873BB';
wwv_flow_imp.g_varchar2_table(38) := '237631DC48C8C21842A0AF2025007D8D97DE7624F0C377BE57EC6D26C291CEFEF72089B9E65680FF57C05ECC2B81E9052400D39BAA91C02E97AF73065BA278F6CA4F948A6C767BCD6F05E40A4096CD22086C5302BD052301E86DC4F4B70B819AC93F67FF';
wwv_flow_imp.g_varchar2_table(39) := '7928AE8B8066E864628F41A96A57014A42B613B84D4002709B9BBD089C15C8D9FFD98D071B7219FCE0E3906F6B0C7205A0D6744844413722D05F372400FD8D991E372E507BF6DF78188B75AFE66F03C43489C0629DD2108101042400030CB2109713A839';
wwv_flow_imp.g_varchar2_table(40) := '53CD65EF9A33DFE57ABD6E4BB915E081C075C740EBF70BF4588304A0C751D3E7260532F9E74CB5D43993FF53210F043E35B186C0DC021280B985D54FE0402067FF071FBD7D2E90AB0035361E087C0EE6A531813EBB2301E873DCF4BA310167FFF70F48AE';
wwv_flow_imp.g_varchar2_table(41) := '8C946E05E439802CF7B7A606020424008E01020B09D49CE12ED495669BA9B915E02A40B3C3376CC77A0D5C02D0EBC8E9773302B567FF7FFA8DAFEF3EFFFBBF67B960F03B5FFE52715C7305204BB1A00204085C1490005CE4B1914059A0E6C1BF722D4A5C';
wwv_flow_imp.g_varchar2_table(42) := '23E02AC0355ACACE2BD06FED12807EC74ECF1B10C8D97F03DD18AE0BB9029065B8C0054C605AEAD0300000100049444154420109C08498AA1A4FC0D9FF7A63EE2AC07AF65A7E4FA0E77712809E474FDF571570F6BF2AFF2E5700B2ACDB0BAD13E8574002';
wwv_flow_imp.g_varchar2_table(43) := 'D0EFD8E9F9CA023F7AE7ED957BA07957011C03EB0AF4DDBA04A0EFF1D3FB950472F6EFEC7325FC83663306590E56794B8040A58004A0124A310204DA147015A0CD7119A157BDC72801E87D04F57F1581D2C37FBFFA4BBFBCFBF2673E6B99C0E0173FF291';
wwv_flow_imp.g_varchar2_table(44) := '8B639C2B00592E16B29100812702128027245610B82C90CBFF974BEC769FFAE967A522B6570AFCBB7FF2C9624957018A440A4C2ED07F851280FEC750040B0BD49CFDFFC2ABAF2EDCABED3617CB9AAB00DB1510198179042400F3B8AA75A3023567FF1B0D';
wwv_flow_imp.g_varchar2_table(45) := '7DD5B0AAAE02BCF9D6AA7DD4F858025B885602B0855114C36202A5B3FF74E4B3FFE81FE7C532A140CD55809AB199B04BAA22D0BD8004A0FB2114C052023567FF79F86FA9FE8CD64ECD55000F038E7654AC15EF36DA95006C631C45D18880B3FFF906A2E6';
wwv_flow_imp.g_varchar2_table(46) := '2A808701E7F357F3F6042400DB1B5311CD2450BAC4ECEC7F26F8836A3FF5F73F74F0E9E9DB5C01C8F2748B3504A613D84A4D1280AD8CA4386615A8B9FCEFEC7FD62178ACBCE6D72B7FF8CEF71ECBFA4180C0650109C0651F5B093C0A38FB7F6458FD47CD';
wwv_flow_imp.g_varchar2_table(47) := '6D00FF8F86D58769E31DD84E781280ED8CA5486612A839FB9FA969D59E10283D0C985B00594EEC6A15010207021280030C6F09DC2AE0F2FFAD72D7EF97AB00A5BD3C0C5812B2FD56812DED2701D8D2688A65160197FF6761BDAB527F19F02E3E3B137814';
wwv_flow_imp.g_varchar2_table(48) := '90003C32F841E0B440CDE57F67FFA7EDE65C5BBA0D90B6DD068882655A816DD52601D8D6788A666101BFFAB730F8F3E6721BA07415C06D80E7585E089C1190009C81B19A40044A97FF53C6B28E40E92A802B00EB8CCB965BDD5A6C1280AD8DA8782613D8';
wwv_flow_imp.g_varchar2_table(49) := 'D2E5FF2FBDF9E62ECB67BFF0DBBBFDF289CFBDBECBB2FFFCFAD7BEBACB3219E0CC15E52A40A909494049C8F691052400238FBED8EF12285D82BEABF28976CE849E09FE33BFF59BBB2C7FF4CD6FEEF6CBBE89FDE75FFBC33FD8654952F0C9DFF87C17C940';
wwv_flow_imp.g_varchar2_table(50) := '690CDC06D88FB2D7FB05B6578304607B632AA289044A97FF4B7F9676A26EDC544D26FE4CE499D033C15F5B49CE9CB36FEA485DD7EEBF5479B7019692D6CE160524005B1C5531DD2DD0EBE5FF5CE6CFA49DC9FB6E84E715A4AED4D97222F0BCAB275F92CC';
wwv_flow_imp.g_varchar2_table(51) := '9CDC6025812B04B6585402B0C55115D3EC02A54BCFB377E0440399A07399FFC4A649562511481B9354365125790EA034166E034C84AD9ACD0948003637A4029A42A0B7CBFF999833414F11FBA53AD246DABA5466E96D6E032C2D3E627BDB8C5902B0CD71';
wwv_flow_imp.g_varchar2_table(52) := '15D51D0235978C5BFAE33F99903331DF11F255BBA6ADB479D54E2B17AE19D395BBA879028B0B48001627D760EB02A5FF9D6CE992F392F16522CE84BC649B692B6DA6EDBC5F7BA9B90DB0761FB5DFB7C0567B2F01D8EAC88A6B3681569EFECF049C89B836';
wwv_flow_imp.g_varchar2_table(53) := 'D08F3E7BB6CBF26FFFE92FEFB2FC877FF12F7759F2FE573EF6F15D96DABA522E6DE7A1C3BC6F7DF11C40EB23A47F6B084800D650D766D302A5FBFFAD743E13704D5FF693FEBFF9E4A776593EFCCA2BBB2CBBE7FFE5FD3FFBF087775992105C9308CCF9D0';
wwv_flow_imp.g_varchar2_table(54) := 'E1F3EE55BD780EA08A49A19B04B6BB930460BB632BB21B046AEE15B770FF3F67FF35E165F2DF4FFA35E553E6DA44A0B62FA97BAE25B7014A75D78C6DA90EDB096C494002B0A5D114CBDD02BDDCFFAF39FBCF997C26FF5B519208A48ED2FE357D29D531C5';
wwv_flow_imp.g_varchar2_table(55) := 'F6D2B319A5B19DA20FEAD89EC0962392006C7974C576B5C08FDE79FBE23E2DDCFFAF39E3CEC49D09FC6230151B5347AE22948AD6F4A954C7BDDB4B63531ADB7BDBB73F81DE042400BD8D98FECE2A50BA4CFCA99F7E366BFB3595D79C7167E2AEA9ABA64C';
wwv_flow_imp.g_varchar2_table(56) := 'AE229492802FFEC51B3555CD5AA63436A5B19DB5732AEF5460DBDD96006C7B7C45778540CD045173AFF98A2667299AB3FFA92BFE959FFB8717ABCCFF6F60EDDF08A8199B9A31BE18A88D0436242001D8D0600AE53E81D23DE25FFCC847EE6B6082BD6B2E';
wwv_flow_imp.g_varchar2_table(57) := 'B54F79F6BFEF727E53A07415605F76CDD716C668CDF8B53DADC0D66B93006C7D84C5379940E91EF3640DDD51D11C67FFB5DDF9F53FF9E3DAA2AB95F3F70056A3D7708302128006074597D611E8E121B135EFB5976E03AC336A2FB75AFA7B002F97F689C0';
wwv_flow_imp.g_varchar2_table(58) := '2581ED6F93006C7F8C45582950BA3FDCC2EFFF9742F9E84FFE64A9C8D0DB4B633C348EE0871390000C37E4023E25D0CBC49087ED4EF57FBF2EF7EAF7EFA77E2DD55DEADBD4FD39559F07014FA958778BC008FB48004618653116057A7800B01884028F02';
wwv_flow_imp.g_varchar2_table(59) := '1E047C64F0834051400250245280C06ED7CA0380A5C9ED5BDFFDEE6CC355AABBD4B7D93A76547169AC3C087804E6E3098131564900C618675116047A7800B010C2EC9BBFF19DEFCCDEC6140D94FE20D0146DA883C0160424005B184531DC2D507A06A097';
wwv_flow_imp.g_varchar2_table(60) := '49E50B5FFF5F775BDC5A41E9CCFBD67AA7DEAF34D653B7A7BEFE0446E9B10460949116E75D02350F97DDD540E5CE6BFE9ADB17BEF26795BD5CB758CD584902D61D23ADB721200168631CF4624581D264D0CABDED1AA26F7CFBDBBBD2BDFA9A7A8ECBFCEE';
wwv_flow_imp.g_varchar2_table(61) := 'B7BE75BCEAC9E7967E4DB2A7317B0269C5CA02E3342F011867AC457A46A0F41B0067765B6575CE6E4B93DB1CB7014A67FF9FFABB7F6F150F8D122070BB8004E0763B7B0E22D0DABDED527F7215E03FFDF117271B9D9AB3FF5FFCE83F98ACBD292A2A19F5';
wwv_flow_imp.g_varchar2_table(62) := '94F44DE1A18E7A81914A4A00461A6DB19E14E8ED37006A2EB52709A899B84F821CAC4C1DA5B3FF14AFE953CA2DB5941EDAEC6DCC9772D3CE58021280B1C65BB437089426931BAABC7B975FFDA55F2ED691893B1378B1E09902B98A903ACE6C7EB1BAA62F';
wwv_flow_imp.g_varchar2_table(63) := '2F0A7B43A06981B13A2701186BBC457B42A0F41060EEBB9FD86DD555B567DC99C0FFFD7FFBAFBB6B12813C4498C93F57116A82ACED4B4D5D4B95298DF952FDD00E81350524006BEA6B9BC01D029FFB57FFBA7AEFC34420C94026F9FDCE799F25937E96FF';
wwv_flow_imp.g_varchar2_table(64) := 'F83FFE60573BF9B77AF6DF62D2B6F7F6DAAEC0683D93008C36E2E27D49A0E733C14C72D74EC04904B26492CF95812C799F25937E9697802E7C48DB3D9EFDEF43EA79ECF7317825708F8004E01E3DFB6E5EA0F42B776B036402CE44BC743FD266DA5EBADD';
wwv_flow_imp.g_varchar2_table(65) := '6BDA6B7DECAE8945D92504C66B430230DE988B786302998833212F1556DA4A9B4BB5A71D0204E6119000CCE3AAD64E044ABF0F5EFA7DF256C2CC849C8979EEFEA48DB435773B4BD45F1AFB25FAA08D760446EC890460C45117F32605323167829E2BB83C';
wwv_flow_imp.g_varchar2_table(66) := '749836E6AA7FEA7A7B49DEA68E5B7D046A052400B552CA11E8402013F4973FF3D9DD948940EA4A9D79E8B00382EA2EFA6340D55403141C334409C098E32EEAE7025B9D04EE4D04F200DD7EE24F5DCFB9BA7A69F10F387505A8B39B1790006C7E8805788F';
wwv_flow_imp.g_varchar2_table(67) := '40EF934826EF9CBD67C9849E25937B96BD4BDEEF975CE6CFF2FAAFFCF35DF6DD97F14A60CB02A3C626011875E4C53D9C4026F42C99DCB32429C892F7FB2597F9B30C87236002030A4800061C742113204080C05E60DC5709C0B8632F7202040810185840';
wwv_flow_imp.g_varchar2_table(68) := '0230F0E00B9D000102A30B8C1CBF0460E4D117FBAEF4F7E0DD0FEFF720298D5D69ECFB8D5CCF09D4094800EA9C942240800081CD098C1D900460ECF1173D010204080C2A20011874E0854D800081D105468F5F0230FA11207E020408101852400230E4B0';
wwv_flow_imp.g_varchar2_table(69) := '0B9A000102A30B885F02E018207041E04B6FBE7961AB4D2D0B18BB964747DF5A109000B4300AFAB09AC0FBDEFFFED5DAD6300102EB096879B79300380A0810185240F237E4B00BFA4040027080E12D010204088C2020C6084800A26021406073025FFC3F';
wwv_flow_imp.g_varchar2_table(70) := 'DFDE5C4C022230A58004604A4D756D4EC024B2B9211510811D8277052400EF3AF8498000010204861290000C35DC822540602FF0BE1FF71B207B8BB15E45BB179000EC25BC0E2960121872D8054D80C0838004E001C13F02E704BEF8176F9CDB647DE302';
wwv_flow_imp.g_varchar2_table(71) := 'C6AEF1015AA97B9A7D4F4002F09E8577030AFC8D1FFFDB03462D64020408F843408E010204061590FC8D38F0623E147005E050C37B0247027FF4CD6F1EADF1B1170163D7CB48E9E75A021280B5E4B5DB84803F07DBC430ACD20963BF0AFBAA8D6AFC6501';
wwv_flow_imp.g_varchar2_table(72) := '09C0CB1E3E117822E0FF2AF784A4F915C6ACF921D2C1060424000D0C822EAC27F0A3B7DF5EAF712DCF2650F3171C8DFD6CFC8D56AC5BC702128063119F8711C804F0FD37CABFE65733990C83B6A14033F6390636149250085C252001B88A4BE1AD08E48B';
wwv_flow_imp.g_varchar2_table(73) := '3F13404D3C7E9FBC46A9CF323906722CF4D97BBDBE4640D9A7021280A726D66C5C205FF8F9E2DF78984387774DD2966321C7C4D060821F52400230E4B08F1B74BEE8F3857F8D805F27BB46AB8DB2D78E598E891C1B6DF45E2FA61750E3290109C02915EB';
wwv_flow_imp.g_varchar2_table(74) := '3629902FF87CD16F323841DD2D906323C7C8DD15A98040270212804E064A37EF13C8177BBEE06FADC5AF95DD2AB7FC7EF78C558E911C2BCBF75A8B730AA8FBB48004E0B48BB51B12C8177ABED83714D25DA17CE9BBDFD97DF60BBFBDFBE46F7C7EF789CF';
wwv_flow_imp.g_varchar2_table(75) := 'BDBE7BFD6B5FBDABBED676BEF7B73672ACE498692D2EFD2130B58004606A51F53525902FF27CA1DFDBA97B27957BDB9F72FFCFFC97FFBCCB3DF2D8A4DE5FFBC33F784C049218E4B365B7CB31B3F7E1D1BB80FE9F1390009C93B1BE7B817C81E78B7C8A40';
wwv_flow_imp.g_varchar2_table(76) := 'AE79AA7C8AF6E6AAE3D2D9FEAF7FF17FCED56C97F5E6D8C931D465E7759A40858004A0024991FE04F2C59D2FF0DA9EBFF6D19FAB2DDA75B99CED9F0B205705CE6DEB697D29597BF6EAABD5E1E418CAB154BD8382CD09E8D0790109C0791B5B3A15C81776';
wwv_flow_imp.g_varchar2_table(77) := 'BEB86BBBFFE94FFCC2EED92B3F71B1F85626C78B416E646369AC5EFBD90FEF32E6B5E1E658CA31555B5E3902BD0848007A1929FDAC12C81775BEB0AB0A3F14CA44F0EC031FD86579F878F1DF3D4F975FACD8C6C9042EDDE2D83792B1CE92B1DFAF2BBDE6';
wwv_flow_imp.g_varchar2_table(78) := '98CAB1552A677B6B02FA734940027049C7B6AE04F2059D2FEADA4E6702C844B02F5FBA34BCA50701F7318FF67A78AB27639F63A0D620C7568EB1DAF2CA11685D4002D0FA08E95F9540BE98F3055D55F8A150BEF833013CBC7DF1EFD92B3FF5E2FDA937A5';
wwv_flow_imp.g_varchar2_table(79) := '7BCBA7F6B16E59816BC728C7408E85DA5EE618CBB1565B5EB97505B47E59400270D9C7D60E04F2859C2FE6DAAEE60B3F5FFCC7E53D07702CD2DFE7D2FDFF53639C6321C7446DB439D672CCD596578E40AB021280564746BFAA04F2459C2FE4AAC20F85F2';
wwv_flow_imp.g_varchar2_table(80) := '459F2FFC87B74FFE9D5B7F58D07300871A6DBDAF199B73639CF539366A23CA319763AFB6BC726B0868B32420012809D9DEAC40BE80F3455CDBC17CC1E78BFE5279CF015CD2697B5BE9198DD2D8E6D8C831521B658EBD1C83B5E59523D09A8004A0B511D1';
wwv_flow_imp.g_varchar2_table(81) := '9F2A817CF1E60BB8AAF043A17CB1E70BFEE1EDC57F9E03B8C8D3F4C6D2FDFFD2D826B81C233956F2BE66C9319863B1A6AC32CB0A68AD2C2001281B29D19840BE70F3C55BDBAD7CA1E78BBDA6FCA97BC487FB95EE311F96F57E5981D2D894C676DFDB1C2B';
wwv_flow_imp.g_varchar2_table(82) := '3966F69F4BAF3916734C96CAD94EA0350109406B23A23F1705F2459B2FDC8B850E36E68B3C5FE807AB2EBEAD295B73AFF96223364E2E5033263563BBEF58CAE6D8D97F2EBDE698CCB1592A67FB5202DAA9119000D42829D38440BE60F3455BDB997C81E7';
wwv_flow_imp.g_varchar2_table(83) := '8BBCB6FCBE5CE95EF1BE9CD77604EEBDFF7F2A921C3B39864E6D3BB52EC7668ED153DBAC23D0A28004A0C551D1410471AE0000100049444154A79302F9823DB9E1C4CA7C71E70BFCC4A6BB57FDFA9FFCF1DD75A86059819AFBFFA77A946328C7D2A96DA7';
wwv_flow_imp.g_varchar2_table(84) := 'D65D738C9EDADFBA6904D452272001A873526A65816BBE58F3859D2FEE5BBB9CBF157F69DFD2BDE64BFBDA368FC0A5FFC9D1BD2DE658CA31555BCF35C76A6D9DCA11984340023087AA3A2715F8C19B6FED6A2FADE68B3A5FD8F774A066FF9A7BCEF7F4C1';
wwv_flow_imp.g_varchar2_table(85) := 'BEF5023563F1DA877EA6BEC21325734CE4D83AB1E9C9AA1CAB39669F6CB0622101CDD40A48006AA5945B45205FA47FFDE65F56B59D2FE87C5157152E142A3D07E036400170C1CD73DCFF3FD5FD1C5B39C64E6D3B5E976336C7EEF17A9F09B42420016869';
wwv_flow_imp.g_varchar2_table(86) := '34F4E525817C81E68BF4A595673EE48B395FD067365BBD6181D2E5FF5BEFFF9F22CB319663EDD4B6E37539767335E078BDCFF30AA8BD5E4002506FA5E4C202F902AD69325FC8F962AE295B5BA6E639809A4BCFB5ED29779B40CD18DC7BF9FFB86739D672';
wwv_flow_imp.g_varchar2_table(87) := 'CC1DAF3FF539CF0348024EC958D7828004A08551D087270239FB7FB2F2C48AFCEF5DF3857C62D35DAB52A7DB0077112EB2F35297FF8F83C9F19163EF78FDA9CF3F78EBAD53ABAD9B4540A5D7084800AED1527611814CFE3567FFF9029EFAECEE30C0D255';
wwv_flow_imp.g_varchar2_table(88) := '80C3B2DEAF23B0E4E5FFE30873ECE5183C5E7FFC395700B21CAFF799C0DA021280B54740FB3709E48B375FC037ED3CD14EF975C09A4BD01335A79A23811AFBB98F91D45FBA52946EBB0A1085F9172D5C272001B8CE4BE999056ACEFEF3859B2FDE99BBB2';
wwv_flow_imp.g_varchar2_table(89) := 'CB65DEB475A91DBF0D704967DE6D6B5DFE3F8EEAD31FFBF8AE749CE40A4096E37D7D26B0A68004604D7D6D3F11A8BAF4FFB31F7EB2DF5C2B4AB701721560AEB6D57B5960CDCBFFC73D2B1D2729EF2A4014E65CD47DAD8004E05A31E56713C8D97FA9F25C';
wwv_flow_imp.g_varchar2_table(90) := 'FACF9979A9DC92DB6B2E452FD99F11DA7AFD6B5F2D86B9C455A27D27724CBA0AB0D7F0DA8B8004A097911AA09F5567FF77FE45B76B196BBED8DD06B85675FEF24914E76FE5E5165C0578D963E94FDABB5E400270BD993D6610A8B93FBAC6977A422D7DB1';
wwv_flow_imp.g_varchar2_table(91) := 'BB0D10A56597D2E5FF657BF36E6B35C9628EF32CEFEEE1278175052400EBFA6BFDB9C00FDFF9DEF377E75F96BCA47BD88B7CB11F7E3EF5DE6D80532AF3AC6BEDF2FF61947920F0F0F3A9F79E0538A572EF3AFBDF222001B845CD3E930B942EFFAF75F6BF';
wwv_flow_imp.g_varchar2_table(92) := '0FB4747FD76D80BDD4FAAF6B1F2B6BB7BFFE08E8412F0212805E466AF07E3E7BE5275615A8B90DE02AC03243D4E2E5FFC3C84BC76A6E016439DCC7FBFB04EC7D9B8004E036377B4D2850F3F47FCD65F809BBF4A4AA9AF64BBF97FEA4522BAE1668F9F2FF';
wwv_flow_imp.g_varchar2_table(93) := '3E981C2BA52B46FBB25E09AC29200158535FDB8F023F7AE7EDC7D7733F5AB9A45AFA526FFDCCF49C6F4FEB4BC6AD1C2B2553CF019484AED9AEECAD0212805BE5EC3799402F97434BB70102E2364014E6596ACEFEE769F9FA5A4BC74A2FC7FCF591DBA327';
wwv_flow_imp.g_varchar2_table(94) := '0109404FA3B5C1BED67C11AEF5F4FF3177CDA55D0F031EAB4DF7B9E6ECBFA563A51479CDB15FAAC3F6DD8EC1ED021280DBEDEC398140E9D7FF5ABBA45B3AB3CBDF047015608203E3A88A9ECEFEF75D2FDD32DA97F34A602D0109C05AF2DAED52C0558076';
wwv_flow_imp.g_varchar2_table(95) := '87AD95B3FFBDD0B3577E6AFFF6E46B29F93DB9939547023EDE232001B847CFBE430AB80AB0FCB0D75CFE5FBE575A24D0B78004A0EFF1EBBEF7A5DF0028FD4EF51A00B90A506AD7B30025A1FAED3597FF5B3BFB4F74A563B774ECA70ECB65015BEF139000';
wwv_flow_imp.g_varchar2_table(96) := 'DCE767EF41054ACF26E459804169260FDBD9FFE4A42A24F02820017864F0632D81D293D03567DB6BF4BDE68CB3E6CC758DBEF7D4668D61CD58F414B3BED60A2877AF8004E05E41FB0F2B507ACABB74E63A2CDC1581970C4B5762AE686AF2A2A5E4B594FC';
wwv_flow_imp.g_varchar2_table(97) := '4EDE211512381290001C81F848A056A0F43060EAA939834D39CB53811A3B67FF4FDD465923CEFB052400F71BAA6150819CE1B90A30DFE0F77CF63F9F8A9A094C27200198CE524D030AB80A30CFA03BFB9FC7753BB58A640A0109C0148AEA1856A0F62A80';
wwv_flow_imp.g_varchar2_table(98) := 'BF0E78DD21E2ECFF3A2FA509DC222001B845CD3E040E046AAE02F8BB00076085B73567FF852A6CDEB880F0A61190004CE3A89681056AAE02E4EF02B80A503E4832F9D79CFD7BF8AF6CA90481928004A024643B810A0157012A90262A52FA0B7B1335A39A';
wwv_flow_imp.g_varchar2_table(99) := '6605746C2A0109C05492EA195AC05580FB87BFF6EC3FD6F7B7A606020424008E010213097CFA631F2FD6E45980F344A54BFFD9D3A5FF288CBD887E3A0109C074966A22B02BFD653ACF029C3E4872F67F7ACB7B6B4BB6EF95F48E00811A0109408D923204';
wwv_flow_imp.g_varchar2_table(100) := '2A0572865AFAE3409FF9ADDFACAC6D9C62A5B3FF98C6761C11919E16B0764A0109C0949AEA22F02050F34060CD19EF435543FCABB178F6CA4F0D612148024B0A480096D4D6D6100279482D67AC9782CD19AF5F0B7C572816EFBE3BFD3397FE9DFD9FB619';
wwv_flow_imp.g_varchar2_table(101) := '6DAD78A71590004CEBA936028F023557013C10B8DBD59CFD9BFC1F0F293F084C2E2001989C54850476BB5C05C899EB258B3C105833015EAAA3E76D89BDE6ECBFE718F57D4A01754D2D2001985A547D049E0BE4CCD5AD80E718472FB9FD519AFCB34B0CF3';
wwv_flow_imp.g_varchar2_table(102) := '6A2140607A0109C0F4A66A24F042C0AD8017142FBDA9B9FD51BA82F252853E6C5E4080D30B4800A6375523811702B91550BA0A30DAAD805CFA4FCC2F904EBCC9E4EFECFF048C5504261490004C88A92A02A7046AAE02E472782E8B9FDA7F4BEB1263622D';
wwv_flow_imp.g_varchar2_table(103) := 'C564F22F098DB65DBC73084800E65055278103816F7FF7FF1E7C3AFFB6E6B2F8F9BDFBD8521BE39FBEF1BFFB08482F09742C2001E878F074BD7D814C647FFA8DAF57753497C57379BCAA708785125B62ACE97ACC6257535699ED0B88701E0109C03CAE6A';
wwv_flow_imp.g_varchar2_table(104) := '25B0CB049689EC1A8A5C1ECF65F26BF6E9A16C624A6CD7F4357631BC661F650910A8179000D45B2949A05AE077BEF267BB4C60D53B1C14ACBD4C7EB04BF36F6F8D2986B16C3E401D9C5140D573094800E69255EF9002DFFEABBFDA65C2FAF69B6FDE1C7F';
wwv_flow_imp.g_varchar2_table(105) := '2E93E772F9CD1534B66362494CB7762B969FFFFDDFDBC5F6D63AEC4780C0530109C053136B08DC249009EA77BEFCA55D26AC9B2A38D82997CB33711EACEAF26D62482C53743EB66E094C21D9571D7A3B9F8004603E5B350F2490892913546DC8EF7BFFFB';
wwv_flow_imp.g_varchar2_table(106) := '8B453371E6DE79B160A305D2F7C43065F7724B20D653D6A92E02A30A4800461D79714F2690092913536D8599FCFFD6873EB4CB6B699F5BEF9D97EA5D62FB677EEB378BCDC4E0C77FFEE7777FF3D5BF532CBB2F10EB98EF3F7BDDB280D8E6149000CCA9AB';
wwv_flow_imp.g_varchar2_table(107) := 'EECD0B6422CA84541B6826BA4CFE29FF631FFC605E2E2EB977FED92FFCF6C5322D6EACEDF30B8B573F2809687120F569D30212804D0FAFE0E614C8C37ED74EFE3FF630D1EDFB94B3DF2404FBCFE75E9304E45EFAB9EDADAD4F5FD3E752BF8E638FCDF1BA';
wwv_flow_imp.g_varchar2_table(108) := '4B75C43E6370A98C6D7D0BE8FDBC021280797DD5BE4181C787FDBEF267573DEC9733DD4C70C71C595733E9E55E7A26D6E3FD5BFB9C3EA6AFA57E25E6C47E5C2EEBB2ED78FDB9CF79E0D26F089CD3B19EC0650109C0651F5B09BC24F038F95FF9A47F26FF';
wwv_flow_imp.g_varchar2_table(109) := '9CEDBF54D1C1874C7A97B6EF8B6662CD8375FBCFADBDDE3BF9EFE38947CCF69F6B5EF300666EC7D49455A61701FD9C5B400230B7B0FA3723900926134D6D4099D4F3805B5E4BFBD43C0F903AF2605DAB49401294F4B1B464822F958959ADDDBEAEDC12C8';
wwv_flow_imp.g_varchar2_table(110) := '18ED3F7B2540E0B28004E0B28FAD041E0532B1648279FC50F12313D83567B1295F7BE9BBC5DF0CB8F6A1BF0AC2C72231AC75C90E19A38C55DE5BFA16D0FBF9052400F31B6BA173814C2899586AC3C8849589ABB6FCBE5CCE8CB3EFFEF3B9D73C6097CBED';
wwv_flow_imp.g_varchar2_table(111) := 'E7B62FBD3E7D499F4AED26B6243AA572C7DB6B5DF6FB65AC3266FBCF5E0910382D200138ED622D8147813C659E09E5F143C58F4C7299B02A8A9E2C927D6B26C95C6ECFC47BB2920557A60FE94BA9C9295C5247A99DFDF68C59C66EFFD96B6F02FABB8480';
wwv_flow_imp.g_varchar2_table(112) := '046009656D7427F0F8B0DF444FFA5F1B7CEDD5834CBCB9F4BEC6330169336DA70FA5F892D024B129952B6D4F1DD724017E43A0246AFBE8021280D18F00F13F11789CFC277ED2FF49238515B549402EBDE7C1C09C8967C9C45CA8FAE6CDA93B4B26FEB499';
wwv_flow_imp.g_varchar2_table(113) := 'B66B2AAB8DA5A6AE2401D7D6970737DD12A8D16DA78C9E2C23200158C6592B9D0864A2C88451DBDD9CDD5EFBB47A4DDDA9F79AB3DD9C8967C9C4FC89CFBDBE3BB794DA3EB75FD6A7EE2CB5137FDABA268694AF596273AD796E09646C6BEA5786C0280212';
wwv_flow_imp.g_varchar2_table(114) := '8051465A9C45814C1099288A059F17C84474EDD9E8F35DAB5E72B63BC7045AD5F80485D2F7C430415527AB887DDA38B9F1C4CA8C6DC6F8C426AB9A12D099A50424004B496BA769814C0C99206A3B99892713506DF95BCB65024D5BB7EEBFD67EE973FA3E';
wwv_flow_imp.g_varchar2_table(115) := '77FB69236DD5B69331CE58D796578EC0960524005B1E5DB15509E469F14C0C55851F0A65C2C9C4F3F076917F692B6D2ED2D8048DA4AFE9F30455555591B6D26655E1874219EB8CF9C35BFF1A14D0A5E5042400CB596BA93181C787FD567AD2FF5A8A6B27';
wwv_flow_imp.g_varchar2_table(116) := 'B96BEB9FAA7C26E2F475AAFA6AEB499B69BBB6BCDF10A895526ECB0212802D8FAED8CE0A3C4EFE573CE9BFBFDF9FD7B395CEBCE1DA496EE6EEBC547D5C724B247D7C69C3821FD276FA704D9379E0D32D816BC4E62EABFE250524004B6A6BAB09817CE1E7';
wwv_flow_imp.g_varchar2_table(117) := '8BBFB633FBC92DAFB5FBCC552E935C9E80CFD96E0BFD491F32E966C9FBB9E2AEAD377D884F5E6BF7C92D811C13B5E59523B0150109C05646521C5502F9A2CF177E55E18742996833B93DBC6DEA5F1281F42B935DFA98092FCBDC9D4C1B59D2F67EC9E7B9';
wwv_flow_imp.g_varchar2_table(118) := 'DBBDB6FEF42D2EB5FBE598C8B1515B5EB97904D4BAAC800460596FADAD28902FF87CD1D77621134826DADAF26B954B1F33E1654942706929F5F1D2BED99636B264D2CF52AA6FCDED71C918D6F621C7468E91DAF2CA11E85D4002D0FB08EA7F95409EFACE';
wwv_flow_imp.g_varchar2_table(119) := '177C55E18742993832813CBCF5AF63818C61C6B236841C2339566ACB2B37A580BA961690002C2DAEBD45051E1FF6EBE449FF4561066AECDA24C06F080C74700C1EAA0460F00360CBE13F4EFE9D3DE9BFE5F15833B62401B975714D1FF2A0A85B02D788DD';
wwv_flow_imp.g_varchar2_table(120) := '57D6DECB0B48009637D7E20202F9E2CE17786D53B99F9D0922AFB5FB28D79740C636CF31E4B5B6E7B9259063A9B6BC72047A129000F4345AFA5A14783CEB7FB8E49F2FEE62E1E705728F3893FFF38F5E362E90B1CE98D7869963491250AB756B39FBAD21';
wwv_flow_imp.g_varchar2_table(121) := '200158435D9B930BEC27FE9CF5E71E6E6D0399087279B8B6BC72DB10C89867EC6BA34912F0F9DFFFBD9D44A0564CB91E0424003D8C923E3E11C8849F254F6C3F2E57DCEBDF5796092013C1FEB3D7B10432F63906AE897A9F08E4984B329025C7E1357528';
wwv_flow_imp.g_varchar2_table(122) := 'FB54C09A75042400EBB86BB55220675DA7969CE967C9D97E96CAEA5E14CB65E04C002F567833A4408E816B938040E5984B329025C7E1A96334EB52D642A055010940AB23A35FB308E401B04CFE799DA501957627902420C744771DDF4C8705B296800460';
wwv_flow_imp.g_varchar2_table(123) := '2D79ED2E2E90493F5FF4795DBC710D362D906322BF2170CBD580A603D339021704240017706CDA8E40BED833F96F272291CC2190AB013956E6A85B9DA705AC5D4F4002B09EBD961710C8995D26FE7CB12FD09C263620906325C78C4460038329848B0212';
wwv_flow_imp.g_varchar2_table(124) := '808B3C36CE2D90097A8E36526FBEC4B3E4FD1C6DF458E7250B13DE7B231AA7240231C9F2DE96E9DECD55EF743D5CA2266DAC29200192333FEF000007C14944415458535FDBBB1FFBE0072753C89776964CFA59F27EB2CA3752D125EF4C781B0973B23062';
wwv_flow_imp.g_varchar2_table(125) := '9225937596C92A7EA828F53EBCF84760350109C06AF41A8E4026E95B1EBECA7EFB2593FDE192F5A9DBF2542036C7DE5917BFA7A5ADD90B64B2CE12BB582519C812BB2CFB7235AF299F3A6ACA6EBD8CF8D6159000ACEBAFF5E702FB2FD77CC1D62CF902DD';
wwv_flow_imp.g_varchar2_table(126) := '2FF942CDF2BC2A2F150287DE71E45781F6BC48ACE2972576596A8ED97D99944F1DCFABF34260350109C06AF41A264080C0C802625F5B4002B0F608689F0001020408AC20200158015D93040810185D40FCEB0B4800D61F033D2040800001028B0B480016';
wwv_flow_imp.g_varchar2_table(127) := '27D7200102044617107F0B0212801646411F0810204080C0C202128085C13547800081D105C4DF868004A08D71D00B0204081020B0A8800460516E8D112040607401F1B7222001686524F48300010204082C28200158105B53040810185D40FCED084800';
wwv_flow_imp.g_varchar2_table(128) := 'DA190B3D2140800001028B09480016A3D6100102044617107F4B0212809646435F0810204080C04202128085A03543800081D105C4DF968004A0ADF1D01B0204081020B08880046011668D102040607401F1B7262001686D44F48700010204082C202001';
wwv_flow_imp.g_varchar2_table(129) := '58005913040810185D40FCED094800DA1B133D224080000102B30B48006627D6000102044617107F8B0212801647459F0810204080C0CC0212809981554F800081D105C4DFA68004A0CD71D12B020408102030AB800460565E95132040607401F1B72A20';
wwv_flow_imp.g_varchar2_table(130) := '01687564F48B0001020408CC282001981157D5040810185D40FCED0A4800DA1D1B3D234080000102B309480066A355310102044617107FCB021280964747DF0810204080C04C0212809960554B800081D105C4DFB68004A0EDF1D13B0204081020308B80';
wwv_flow_imp.g_varchar2_table(131) := '0460165695122040607401F1B72E2001687D84F48F0001020408CC20200198015595040810185D40FCED0B4800DA1F233D244080000102930B4800262755210102044617107F0F0212801E46491F0910204080C0C402128089415547800081D105C4DF87';
wwv_flow_imp.g_varchar2_table(132) := '8004A08F71D24B020408102030A9800460524E95112040607401F1F7222001E865A4F49300010204084C28200198105355040810185D40FCFD084800FA192B3D2540800001029309480026A354110102044617107F4F0212809E464B5F0910204080C044';
wwv_flow_imp.g_varchar2_table(133) := '02128089205543800081D105C4DF978004A0AFF1D25B02040810203089800460124695102040607401F1F7262001E86DC4F49700010204084C20200198005115040810185D40FCFD094800FA1B333D264080000102770B4800EE2654010102044617107F';
wwv_flow_imp.g_varchar2_table(134) := '8F0212801E474D9F0910204080C09D0212803B01ED4E800081D105C4DFA78004A0CF71D36B020408102070978004E02E3E3B132040607401F1F72A2001E875E4F49B0001020408DC212001B803CFAE040810185D40FCFD0A4800FA1D3B3D274080000102';
wwv_flow_imp.g_varchar2_table(135) := '370B48006EA6B3230102044617107FCF0212809E474FDF0910204080C08D0212801BE1EC46800081D105C4DFB78004A0EFF1D37B020408102070938004E026363B112040607401F1F72E2001E87D04F59F0001020408DC202001B801CD2E040810185D40';
wwv_flow_imp.g_varchar2_table(136) := 'FCFD0B4800FA1F4311102040800081AB0524005793D981000102A30B887F0B0212802D8CA2180810204080C0950212802BC114274080C0E802E2DF868004601BE3280A020408102070958004E02A2E8509102030BA80F8B7222001D8CA488A8300010204';
wwv_flow_imp.g_varchar2_table(137) := '085C212001B8024B510204088C2E20FEED084800B6339622214080000102D50212806A2A0509102030BA80F8B7242001D8D2688A850001020408540A48002AA114234080C0E802E2DF968004605BE3291A020408102050252001A8625288000102A30B88';
wwv_flow_imp.g_varchar2_table(138) := '7F6B021280AD8DA878081020408040858004A00249110204088C2E20FEED094800B637A622224080000102450109409148010204088C2E20FE2D0A4800B638AA622240800001020501094001C8660204088C2E20FE6D0A4800B639AEA222408000010217';
wwv_flow_imp.g_varchar2_table(139) := '05240017796C244080C0E802E2DFAA800460AB232B2E0204081020704140027001C7260204088C2E20FEED0A4800B63BB6222340800001026705240067696C204080C0E802E2DFB2800460CBA32B360204081020704640027006C66A0204088C2E20FE6D';
wwv_flow_imp.g_varchar2_table(140) := '0B4800B63DBEA2234080000102270524002759AC244080C0E802E2DFBA800460EB232C3E0204081020704240027002C52A0204088C2E20FEED0B4800B63FC6222440800001024F0424004F48AC204080C0E802E21F41400230C2288B9100010204081C09';
wwv_flow_imp.g_varchar2_table(141) := '48008E407C244080C0E802E21F43400230C6388B920001020408BC2420017889C3070204088C2E20FE51042400A38CB4380910204080C0818004E000C35B0204088C2E20FE71042400E38CB5480910204080C00B0109C00B0A6F08102030BA80F8471290';
wwv_flow_imp.g_varchar2_table(142) := '008C34DA62254080000102CF052400CF21BC102040607401F18F252001186BBC454B80000102041E0524008F0C7E102040607401F18F262001186DC4C54B80000102041E0424000F08FE112040607401F18F272001186FCC454C80000102047612000701';
wwv_flow_imp.g_varchar2_table(143) := '01020486170030A2800460C4511733010204080C2F200118FE10004080C0E802E21F53400230E6B88B9A00010204061790000C7E00089F0081D105C43FAA800460D4911737010204080C2D2001187AF8054F80C0E802E21F57400230EED88B9C00010204';
wwv_flow_imp.g_varchar2_table(144) := '061690000C3CF8422740607401F18F2C20011879F4C54E80000102C30A4800861D7A81132030BA80F8C716F8FF000000FFFF94F470A600000006494441540300C6B2E2004FD661A40000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24148588239437285)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(24149881177437286)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24158254398437353)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(24158254398437353)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(24158948339437362)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(24158639012437360)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/course_section_course_code
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24226743569511221)
,p_lov_name=>'COURSE_SECTION.COURSE_CODE'
,p_static_id=>'course-section-course-code'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.course_code || '' - '' || cs.semester || '' - '' || cs.meeting_times AS display_value,',
'       cs.section_id AS return_value',
'FROM COURSE_SECTION cs',
'JOIN COURSE c ON c.course_code = cs.course_code',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'RETURN_VALUE'
,p_display_column_name=>'DISPLAY_VALUE'
,p_version_scn=>'SH256:cbV_jZrU8wrRMG4WTV_jrccXIxuVvQpmObmO_pDIkQA'
,p_created_on=>wwv_flow_imp.dz('20261127000259Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032323Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/user_interface/lovs/department_department_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24289482398329667)
,p_lov_name=>'DEPARTMENT.DEPARTMENT_NAME'
,p_static_id=>'department-department-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'DEPARTMENT'
,p_return_column_name=>'DEPARTMENT_ID'
,p_display_column_name=>'DEPARTMENT_NAME'
,p_default_sort_column_name=>'DEPARTMENT_NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:jIX4GBdyTxJpZfTWOrVX6DprML_IAZ04yofA5PJ0XVs'
,p_created_on=>wwv_flow_imp.dz('20261127021923Z')
,p_updated_on=>wwv_flow_imp.dz('20261127021923Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/user_interface/lovs/student_student_program
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24226233859511218)
,p_lov_name=>'STUDENT.STUDENT_PROGRAM'
,p_static_id=>'student-student-program'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.first_name || '' '' || p.last_name AS display_value,',
'       s.student_id AS return_value',
'FROM STUDENT s',
'JOIN PERSON p ON p.person_id = s.student_id',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'RETURN_VALUE'
,p_display_column_name=>'DISPLAY_VALUE'
,p_version_scn=>'SH256:1CpUD-ei3lSzXrU0AhGB9I1Cl_pg-qsT9RPMf6bhC9U'
,p_created_on=>wwv_flow_imp.dz('20261127000259Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032250Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(24150160273437290)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(24144990860437158)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033849Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24162976446453230)
,p_short_name=>'ADV 1 - Department Statistics'
,p_static_id=>'adv-1-department-statistics'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261126235319Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235319Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24422693068676079)
,p_short_name=>'Course'
,p_static_id=>'course'
,p_link=>'f?p=&APP_ID.:48:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>48
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24189853133485756)
,p_short_name=>'Course Offerings'
,p_static_id=>'course-offerings'
,p_link=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>14
,p_created_on=>wwv_flow_imp.dz('20261126235844Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235844Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24177267501477866)
,p_short_name=>'Courses with no sections'
,p_static_id=>'courses-with-no-sections'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261126235725Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235725Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24407071923670420)
,p_short_name=>'Department'
,p_static_id=>'department'
,p_link=>'f?p=&APP_ID.:46:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>46
,p_created_on=>wwv_flow_imp.dz('20261127031611Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031611Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24467425933684949)
,p_short_name=>'Enrollment'
,p_static_id=>'enrollment'
,p_link=>'f?p=&APP_ID.:54:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>54
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24173752634475945)
,p_short_name=>'Everyone with their role'
,p_static_id=>'everyone-with-their-role'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261126235706Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24168541292469786)
,p_short_name=>'GPA statistics'
,p_static_id=>'gpa-statistics'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261126235604Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235604Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24145190919437161)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24448470035681352)
,p_short_name=>'Instructor'
,p_static_id=>'instructor'
,p_link=>'f?p=&APP_ID.:52:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>52
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24201309877489643)
,p_short_name=>'Instructor Summary'
,p_static_id=>'instructor-summary'
,p_link=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>18
,p_created_on=>wwv_flow_imp.dz('20261126235923Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235923Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24180793484479844)
,p_short_name=>'Instructors with waitlisted students'
,p_static_id=>'instructors-with-waitlisted-students'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261126235745Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235745Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24333540044433097)
,p_short_name=>'Main Menu'
,p_static_id=>'main-menu'
,p_link=>'f?p=&APP_ID.:31:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>31
,p_created_on=>wwv_flow_imp.dz('20261127023637Z')
,p_updated_on=>wwv_flow_imp.dz('20261127023637Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24394054121657393)
,p_short_name=>'People'
,p_static_id=>'people'
,p_link=>'f?p=&APP_ID.:43:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>43
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24194999265487695)
,p_short_name=>'Section Summary'
,p_static_id=>'section-summary'
,p_link=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>16
,p_created_on=>wwv_flow_imp.dz('20261126235903Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235903Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24436677572678414)
,p_short_name=>'Student'
,p_static_id=>'student'
,p_link=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>50
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031730Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24184296638482858)
,p_short_name=>'Student Enrollments'
,p_static_id=>'student-enrollments'
,p_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>12
,p_created_on=>wwv_flow_imp.dz('20261126235815Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235815Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(24145876531437178)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.1'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>2243014446517417
,p_default_page_template=>4073832297226169690
,p_default_dialog_template=>2101883943284197310
,p_error_template=>2102634289808461002
,p_printer_friendly_template=>4073832297226169690
,p_login_template=>2102634289808461002
,p_default_button_template=>4073839297780169708
,p_default_region_template=>4073835273271169698
,p_default_chart_template=>4073835273271169698
,p_default_form_template=>4073835273271169698
,p_default_reportr_template=>4073835273271169698
,p_default_wizard_template=>4073835273271169698
,p_default_menur_template=>2532939663579242476
,p_default_listr_template=>4073835273271169698
,p_default_irr_template=>2102002977963900996
,p_default_report_template=>2540130677583398057
,p_default_label_template=>1610598304472262251
,p_default_menu_template=>4073839682315169711
,p_default_list_template=>4073837480889169704
,p_default_top_nav_list_temp=>2528231041045349458
,p_default_side_nav_list_temp=>2469215554099805162
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2127905476394690047
,p_default_dialogr_template=>4502917002193490937
,p_default_option_label=>1610598304472262251
,p_default_required_label=>1610598484065263269
,p_default_navbar_list_template=>2849019392706229583
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.1/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4073840274158169736,2000,'universal-theme',8842.261)
,p_version_scn=>'SH256:RQZ7_KKNFF7leXIrwskeQw4WaazlZwly2sNGWk8hwQo'
,p_version_scn_master=>'SH256:WOPVC8vP1TPWUxczh2dJ4mCZcNGSTzA1cn8DjR2oQjY'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(24144310336437142)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(24144575145437152)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261126235038Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235038Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24550839808697610)
,p_plug_name=>'EnrollIQ Styles'
,p_static_id=>'eiq-css'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10000
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  htp.p(''<style>'');',
'  htp.p(''.t-Body-main, .t-Body-content { background: #f4f6fa; }'');',
'  htp.p(''.t-Region, .t-Card { border-radius: 14px; border: 1px solid #e6e9f0; box-shadow: 0 1px 3px rgba(16,24,40,.06); }'');',
'  htp.p(''.t-Header { background: linear-gradient(90deg, #0f172a, #1e3a8a); }'');',
'  htp.p(''.t-Header-logo-link, .t-Header .t-Button--header, .t-Header .t-Button--header .a-Icon { color: #fff; font-weight: 700; letter-spacing: .3px; }'');',
'  htp.p(''.t-BreadcrumbRegion { background: transparent; }'');',
'  htp.p(''.t-BreadcrumbRegion-title { font-weight: 700; color: #0f172a; }'');',
'  htp.p(''.a-IRR-table th { background: #f8fafc; color: #475569; font-size: 12px; text-transform: uppercase; letter-spacing: .4px; }'');',
'  htp.p(''.a-IRR-table td { padding-top: 10px; padding-bottom: 10px; }'');',
'  htp.p(''.a-IRR-table tr:hover td { background: #f1f5ff; }'');',
'  htp.p(''.t-Button--hot { background: #2563eb; border-radius: 10px; font-weight: 600; }'');',
'  htp.p(''.t-Button--hot:hover { background: #1d4ed8; }'');',
'  htp.p(''.pill { display: inline-block; padding: 2px 10px; border-radius: 999px; font-size: 12px; font-weight: 600; }'');',
'  htp.p(''.pill-Enrolled { background: #dcfce7; color: #166534; }'');',
'  htp.p(''.pill-Completed { background: #dbeafe; color: #1e40af; }'');',
'  htp.p(''.pill-Waiting { background: #fef3c7; color: #92400e; }'');',
'  htp.p(''.pill-Dropped { background: #fee2e2; color: #991b1b; }'');',
'  htp.p(''.t-Header, .t-Header-branding, .t-Header-nav { background: linear-gradient(90deg, #0f172a, #1e3a8a) !important; }'');',
'  htp.p(''.t-Body-nav, .t-Body-nav .a-TreeView { background: #0f172a !important; }'');',
'  htp.p(''.t-Body-nav .a-TreeView-label, .t-Body-nav .a-TreeView-content { color: #cbd5e1 !important; }'');',
'  htp.p(''.t-Body-nav .a-TreeView-content.is-current, .t-Body-nav .a-TreeView-content.is-selected { background: #1e3a8a !important; color: #ffffff !important; }'');',
'  htp.p(''.t-HeroRegion { background: linear-gradient(90deg, #0f172a, #1d4ed8) !important; border: none !important; border-radius: 0 0 16px 16px; box-shadow: none !important; }'');',
'  htp.p(''.t-HeroRegion-title, .t-HeroRegion-title a { color: #ffffff !important; }'');',
'  htp.p(''.t-HeroRegion-icon { display: inline-block; width: 64px; height: 64px; border-radius: 16px; background: linear-gradient(135deg, #3b82f6, #1d4ed8) url("data:image/svg+xml;utf8,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24'
||'%22%3E%3Cpath fill=%22white%22 d=%22M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5 13.18v4L12 21l7-3.82v-4L12 17l-7-3.82z%22/%3E%3C/svg%3E") center / 58% no-repeat !important; }'');',
'  htp.p(''.t-HeroRegion-icon img, .t-HeroRegion-icon .t-Icon, .t-HeroRegion-icon span { visibility: hidden !important; }'');',
'  htp.p(''.t-Body-title, .t-BreadcrumbRegion { background: #ffffff !important; border-bottom: 1px solid #e6e9f0; }'');',
'  htp.p(''.t-BreadcrumbRegion-title { color: #0f172a !important; }'');',
'  htp.p(''.a-IRR-table th a, .a-IRR-header a { color: #475569 !important; }'');',
'  htp.p(''.t-Button--hot, .t-Button--primary { background: #2563eb !important; color: #fff !important; border-radius: 10px !important; }'');',
'  htp.p(''#eiq-css, .t-Region#eiq-css, .t-Region:has(.eiq-marker) { display: none !important; }'');',
'  htp.p(''</style><span class=eiq-marker></span>'');',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'EnrollIQ'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261218232708Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24246280850560810)
,p_plug_name=>'Dashboard'
,p_static_id=>'dashboard'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_max number;',
'  l_cls varchar2(10);',
'begin',
'  htp.p(''<style>'');',
'  htp.p(''.eiq-sub { color: #64748b; font-size: 15px; margin: 4px 0 18px 2px; }'');',
'  htp.p(''.eiq-kpis { display: grid; grid-template-columns: repeat(5, 1fr); gap: 16px; margin-bottom: 20px; }'');',
'  htp.p(''.eiq-kpi { background: #fff; border: 1px solid #e6e9f0; border-radius: 14px; padding: 18px 20px; box-shadow: 0 1px 3px rgba(16,24,40,.06); }'');',
'  htp.p(''.eiq-kpi .fa { font-size: 20px; color: #2563eb; }'');',
'  htp.p(''.eiq-kpi-val { font-size: 36px; font-weight: 700; color: #0f172a; line-height: 1.1; margin-top: 8px; }'');',
'  htp.p(''.eiq-kpi-lbl { font-size: 12px; font-weight: 600; letter-spacing: .5px; text-transform: uppercase; color: #64748b; margin-top: 4px; }'');',
'  htp.p(''.eiq-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }'');',
'  htp.p(''.eiq-card { background: #fff; border: 1px solid #e6e9f0; border-radius: 14px; padding: 20px 22px; box-shadow: 0 1px 3px rgba(16,24,40,.06); }'');',
'  htp.p(''.eiq-card h3 { margin: 0 0 14px 0; font-size: 16px; font-weight: 700; color: #0f172a; }'');',
'  htp.p(''.eiq-row { display: grid; grid-template-columns: 170px 1fr 56px; align-items: center; gap: 10px; margin: 9px 0; font-size: 13px; }'');',
'  htp.p(''.eiq-name { color: #334155; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }'');',
'  htp.p(''.eiq-track { background: #eef2f7; border-radius: 999px; height: 10px; overflow: hidden; }'');',
'  htp.p(''.eiq-bar { background: linear-gradient(90deg, #3b82f6, #2563eb); height: 10px; border-radius: 999px; }'');',
'  htp.p(''.eiq-bar.warn { background: linear-gradient(90deg, #f59e0b, #d97706); }'');',
'  htp.p(''.eiq-bar.full { background: linear-gradient(90deg, #ef4444, #dc2626); }'');',
'  htp.p(''.eiq-num { text-align: right; color: #0f172a; font-weight: 600; }'');',
'  htp.p(''@media (max-width: 900px) { .eiq-kpis { grid-template-columns: repeat(2, 1fr); } .eiq-grid { grid-template-columns: 1fr; } }'');',
'  htp.p(''</style>'');',
'  htp.p(''<div class="eiq-sub">Course enrolment, capacity and waitlist management</div>'');',
'  htp.p(''<div class="eiq-kpis">'');',
'  for r in (select ''Students'' lbl, count(*) val, ''fa-users'' ic from student',
'            union all select ''Courses'', count(*), ''fa-book'' from course',
'            union all select ''Sections'', count(*), ''fa-calendar'' from course_section',
'            union all select ''Enrolled'', count(*), ''fa-check-circle'' from enrollment where status = ''Enrolled''',
'            union all select ''Waitlisted'', count(*), ''fa-clock-o'' from waitlist where status = ''Waiting'') loop',
'    htp.p(''<div class="eiq-kpi"><span class="fa ''||r.ic||''"></span><div class="eiq-kpi-val">''||r.val||''</div><div class="eiq-kpi-lbl">''||apex_escape.html(r.lbl)||''</div></div>'');',
'  end loop;',
'  htp.p(''</div>'');',
'  htp.p(''<div class="eiq-grid">'');',
'  htp.p(''<div class="eiq-card"><h3>Enrollments by department</h3>'');',
'  select nvl(max(cnt), 1) into l_max',
'    from (select count(e.enrollment_id) cnt',
'            from department d',
'            left join course c on c.department_id = d.department_id',
'            left join course_section s on s.course_code = c.course_code',
'            left join enrollment e on e.section_id = s.section_id and e.status = ''Enrolled''',
'           group by d.department_name);',
'  for r in (select d.department_name nm, count(e.enrollment_id) cnt',
'              from department d',
'              left join course c on c.department_id = d.department_id',
'              left join course_section s on s.course_code = c.course_code',
'              left join enrollment e on e.section_id = s.section_id and e.status = ''Enrolled''',
'             group by d.department_name',
'             order by cnt desc, d.department_name) loop',
'    htp.p(''<div class="eiq-row"><span class="eiq-name">''||apex_escape.html(r.nm)||''</span><div class="eiq-track"><div class="eiq-bar" style="width:''||round(100*r.cnt/l_max)||''%"></div></div><span class="eiq-num">''||r.cnt||''</span></div>'');',
'  end loop;',
'  htp.p(''</div>'');',
'  htp.p(''<div class="eiq-card"><h3>Section seat usage</h3>'');',
'  for r in (select c.course_name || '' - '' || s.semester nm, s.number_enrolled ne, s.section_capacity cap,',
'                   round(100 * s.number_enrolled / nullif(s.section_capacity, 0)) pct',
'              from course_section s',
'              join course c on c.course_code = s.course_code',
'             order by pct desc nulls last, c.course_name',
'             fetch first 8 rows only) loop',
'    l_cls := case when r.pct >= 100 then ''full'' when r.pct >= 80 then ''warn'' else '''' end;',
'    htp.p(''<div class="eiq-row"><span class="eiq-name">''||apex_escape.html(r.nm)||''</span><div class="eiq-track"><div class="eiq-bar ''||l_cls||''" style="width:''||least(nvl(r.pct, 0), 100)||''%"></div></div><span class="eiq-num">''||r.ne||''/''||r.cap||''<'
||'/span></div>'');',
'  end loop;',
'  htp.p(''</div>'');',
'  htp.p(''</div>'');',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127001253Z')
,p_updated_on=>wwv_flow_imp.dz('20261127001637Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24157673728437342)
,p_plug_name=>'EnrollIQ'
,p_static_id=>'university-enrollment-system'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2675494171183407654
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/EiqLogo.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261218232708Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Department Statistics'
,p_alias=>'DEPARTMENT-STATISTICS'
,p_step_title=>'Department Statistics'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235319Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127034108Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24163142684453416)
,p_plug_name=>'Department Statistics'
,p_static_id=>'adv-1-department-statistics'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT d.department_name              AS "Department",',
'       COUNT(DISTINCT cs.section_id)  AS "Sections",',
'       COUNT(e.enrollment_id)         AS "Enrollments",',
'       COUNT(DISTINCT s.student_id)   AS "Students",',
'       SUM(e.credit_earned)           AS "Credits Earned"',
'FROM DEPARTMENT d',
'JOIN COURSE c          ON c.department_id = d.department_id',
'JOIN COURSE_SECTION cs ON cs.course_code = c.course_code',
'JOIN ENROLLMENT e      ON e.section_id = cs.section_id',
'JOIN STUDENT s         ON s.student_id = e.student_id',
'WHERE e.status IN (''Enrolled'', ''Completed'')',
'GROUP BY d.department_name',
'HAVING COUNT(e.enrollment_id) >= 1',
'ORDER BY "Enrollments" DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261127034108Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24163306185453416)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9611466376755807
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235341Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24166064641453447)
,p_db_column_name=>'Credits Earned'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Credits Earned'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235321Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24164525278453434)
,p_db_column_name=>'Department'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Department'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235321Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24165327247453444)
,p_db_column_name=>'Enrollments'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Enrollments'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235321Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24164870327453443)
,p_db_column_name=>'Sections'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Sections'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235321Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24165640975453446)
,p_db_column_name=>'Students'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Students'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235321Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235321Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24166656225455453)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'Department:Sections:Enrollments:Students:Credits Earned'
,p_created_on=>wwv_flow_imp.dz('20261126235341Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235341Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24162406150453224)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235319Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235319Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'GPA statistics'
,p_alias=>'GPA-STATISTICS'
,p_step_title=>'GPA statistics'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235604Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127000953Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24167975115469785)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235604Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235604Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24168753373469917)
,p_plug_name=>'GPA statistics'
,p_static_id=>'gpa-statistics'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT student_program                AS "Program",',
'       COUNT(*)                       AS "Students",',
'       ROUND(AVG(gpa), 2)             AS "Avg GPA",',
'       MIN(gpa)                       AS "Min GPA",',
'       MAX(gpa)                       AS "Max GPA",',
'       NVL(ROUND(STDDEV(gpa), 2), 0)  AS "Std Dev"',
'FROM STUDENT',
'GROUP BY student_program',
'HAVING COUNT(*) >= 1',
'ORDER BY "Avg GPA" DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000953Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24168932666469917)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9617092857772308
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000953Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24170860727469928)
,p_db_column_name=>'Avg GPA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Avg Gpa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235606Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24171657715469931)
,p_db_column_name=>'Max GPA'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Max Gpa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235606Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24171299352469929)
,p_db_column_name=>'Min GPA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Min Gpa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235606Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24170120502469924)
,p_db_column_name=>'Program'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Program'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235606Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24172125115469932)
,p_db_column_name=>'Std Dev'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Std Dev'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235606Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24170483760469926)
,p_db_column_name=>'Students'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Students'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235606Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235606Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24244164267552697)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'Program:Students:Avg GPA:Min GPA:Max GPA:Std Dev'
,p_created_on=>wwv_flow_imp.dz('20261127000953Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000953Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Everyone with their role'
,p_alias=>'EVERYONE-WITH-THEIR-ROLE'
,p_step_title=>'Everyone with their role'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235706Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127000954Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24173182529475944)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235706Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24174023160476074)
,p_plug_name=>'Everyone with their role'
,p_static_id=>'everyone-with-their-role'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.first_name || '' '' || p.last_name AS "Name",',
'       ''Student''                          AS "Role"',
'FROM PERSON p',
'JOIN STUDENT s ON p.person_id = s.student_id',
'UNION',
'SELECT p.first_name || '' '' || p.last_name,',
'       ''Instructor''',
'FROM PERSON p',
'JOIN INSTRUCTOR i ON p.person_id = i.instructor_id',
'ORDER BY "Role", "Name"'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000954Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24174045226476074)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9622205417778465
,p_created_on=>wwv_flow_imp.dz('20261126235707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000954Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24175287410476079)
,p_db_column_name=>'Name'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235707Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24175693713476082)
,p_db_column_name=>'Role'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Role'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235707Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24244714815552808)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'Name:Role'
,p_created_on=>wwv_flow_imp.dz('20261127000954Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000954Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Courses with no sections'
,p_alias=>'COURSES-WITH-NO-SECTIONS'
,p_step_title=>'Courses with no sections'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235725Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24176701229477864)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235725Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235725Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24177454521477991)
,p_plug_name=>'Courses with no sections'
,p_static_id=>'courses-with-no-sections'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT course_code AS "Course",',
'       course_name AS "Course Name"',
'FROM COURSE',
'MINUS',
'SELECT c.course_code,',
'       c.course_name',
'FROM COURSE c',
'JOIN COURSE_SECTION cs ON c.course_code = cs.course_code',
'ORDER BY 1'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235726Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24177581051477992)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9625741242780383
,p_created_on=>wwv_flow_imp.dz('20261126235726Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24178819134477996)
,p_db_column_name=>'Course'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Course'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235726Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235726Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24179197881477999)
,p_db_column_name=>'Course Name'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Course Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235726Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235726Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24245178989552920)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'Course:Course Name'
,p_created_on=>wwv_flow_imp.dz('20261127000956Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Instructors with waitlisted students'
,p_alias=>'INSTRUCTORS-WITH-WAITLISTED-STUDENTS'
,p_step_title=>'Instructors with waitlisted students'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235745Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24180186348479843)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235745Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235745Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24180997231479968)
,p_plug_name=>'Instructors with waitlisted students'
,p_static_id=>'instructors-with-waitlisted-students'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.first_name || '' '' || p.last_name AS "Instructor",',
'       d.department_name                  AS "Department"',
'FROM INSTRUCTOR i',
'JOIN PERSON p     ON i.instructor_id = p.person_id',
'JOIN DEPARTMENT d ON i.department_id = d.department_id',
'WHERE EXISTS (SELECT 1',
'              FROM COURSE_SECTION cs',
'              JOIN WAITLIST w ON w.section_id = cs.section_id',
'              WHERE cs.instructor_id = i.instructor_id',
'                AND w.status = ''Waiting'')',
'ORDER BY "Instructor"'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235746Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24181134888479968)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9629295079782359
,p_created_on=>wwv_flow_imp.dz('20261126235746Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24182724283479976)
,p_db_column_name=>'Department'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Department'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235746Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235746Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24182266335479974)
,p_db_column_name=>'Instructor'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Instructor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235746Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235746Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24245731910552998)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'Instructor:Department'
,p_created_on=>wwv_flow_imp.dz('20261127000956Z')
,p_updated_on=>wwv_flow_imp.dz('20261127000956Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Student Enrollments'
,p_alias=>'STUDENT-ENROLLMENTS'
,p_step_title=>'Student Enrollments'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235815Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126235820Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24183711363482857)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235815Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235815Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24184501491482983)
,p_plug_name=>'Student Enrollments'
,p_static_id=>'student-enrollments'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'SELECT * FROM vw_student_enrollments ORDER BY student_id'
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235820Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24184572311482983)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9632732502785374
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235820Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24187346885482995)
,p_db_column_name=>'COURSE_CODE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Course Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235816Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24187767596482997)
,p_db_column_name=>'ENROLLMENT_STATUS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Enrollment Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235816Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24186991373482993)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Section Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235816Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24185830913482988)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Student Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235816Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24186202125482990)
,p_db_column_name=>'STUDENT_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Student Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235816Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24186555204482992)
,p_db_column_name=>'STUDENT_PROGRAM'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Student Program'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235816Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235816Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24188197335483352)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STUDENT_ID:STUDENT_NAME:STUDENT_PROGRAM:SECTION_ID:COURSE_CODE:ENROLLMENT_STATUS'
,p_created_on=>wwv_flow_imp.dz('20261126235820Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235820Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>'Course Offerings'
,p_alias=>'COURSE-OFFERINGS'
,p_step_title=>'Course Offerings'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235844Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127011402Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189275957485754)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235844Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235844Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190063159485884)
,p_plug_name=>'Course Offerings'
,p_static_id=>'course-offerings'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'SELECT * FROM vw_course_offerings ORDER BY section_id'
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261127011402Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24190144956485884)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9638305147788275
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261127011402Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192973512485897)
,p_db_column_name=>'CLASSROOM'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Classroom'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235845Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24191765131485891)
,p_db_column_name=>'COURSE_CODE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Course Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235845Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192230568485893)
,p_db_column_name=>'COURSE_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Course Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235845Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24193397185485898)
,p_db_column_name=>'INSTRUCTOR_NAME'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Instructor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235845Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24191413266485889)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Section Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235845Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192628513485895)
,p_db_column_name=>'SEMESTER'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Semester'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235845Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235845Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24273333373937558)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SECTION_ID:COURSE_CODE:COURSE_NAME:SEMESTER:CLASSROOM:INSTRUCTOR_NAME'
,p_created_on=>wwv_flow_imp.dz('20261127011402Z')
,p_updated_on=>wwv_flow_imp.dz('20261127011402Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00016
begin
wwv_flow_imp_page.create_page(
 p_id=>16
,p_name=>'Section Summary'
,p_alias=>'SECTION-SUMMARY'
,p_step_title=>'Section Summary'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235903Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127013034Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24194370185487694)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235903Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235903Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24195238436487831)
,p_plug_name=>'Section Summary'
,p_static_id=>'section-summary'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'SELECT * FROM vw_section_summary ORDER BY section_id'
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261127013034Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24195258339487831)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9643418530790222
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261127013034Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24199323375487850)
,p_db_column_name=>'AVAILABLE_SEATS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Available Seats'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24196889076487840)
,p_db_column_name=>'COURSE_CODE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Course Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24197270908487842)
,p_db_column_name=>'COURSE_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Course Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24198072997487845)
,p_db_column_name=>'INSTRUCTOR_NAME'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Instructor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24198903713487848)
,p_db_column_name=>'NUMBER_ENROLLED'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Number Enrolled'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24198497745487846)
,p_db_column_name=>'SECTION_CAPACITY'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Section Capacity'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24196458851487837)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Section Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24197642863487843)
,p_db_column_name=>'SEMESTER'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Semester'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24199666382487851)
,p_db_column_name=>'STUDENTS_WAITING'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Students Waiting'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235905Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235905Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24276050171036749)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SECTION_ID:COURSE_CODE:COURSE_NAME:SEMESTER:INSTRUCTOR_NAME:SECTION_CAPACITY:NUMBER_ENROLLED:AVAILABLE_SEATS:STUDENTS_WAITING'
,p_created_on=>wwv_flow_imp.dz('20261127013034Z')
,p_updated_on=>wwv_flow_imp.dz('20261127013034Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00018
begin
wwv_flow_imp_page.create_page(
 p_id=>18
,p_name=>'Instructor Summary'
,p_alias=>'INSTRUCTOR-SUMMARY'
,p_step_title=>'Instructor Summary'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261126235923Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127011404Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24200704442489642)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261126235923Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235923Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24201496262489768)
,p_plug_name=>'Instructor Summary'
,p_static_id=>'instructor-summary'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'SELECT * FROM vw_instructor_summary ORDER BY instructor_id'
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261127011404Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24201634264489768)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9649794455792159
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261127011404Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24203630702489777)
,p_db_column_name=>'DEPARTMENT_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Department Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235924Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24202766026489773)
,p_db_column_name=>'INSTRUCTOR_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Instructor Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235924Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24203199226489775)
,p_db_column_name=>'INSTRUCTOR_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Instructor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235924Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24204019154489778)
,p_db_column_name=>'SECTIONS_TAUGHT'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Sections Taught'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235924Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24204391141489780)
,p_db_column_name=>'STUDENTS_ENROLLED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Students Enrolled'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261126235924Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235924Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24273783334937797)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'INSTRUCTOR_ID:INSTRUCTOR_NAME:DEPARTMENT_NAME:SECTIONS_TAUGHT:STUDENTS_ENROLLED'
,p_created_on=>wwv_flow_imp.dz('20261127011404Z')
,p_updated_on=>wwv_flow_imp.dz('20261127011404Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00031
begin
wwv_flow_imp_page.create_page(
 p_id=>31
,p_name=>'Main Menu'
,p_alias=>'MAIN-MENU'
,p_step_title=>'Main Menu'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261127023637Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127035544Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24333008656433096)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127023637Z')
,p_updated_on=>wwv_flow_imp.dz('20261127023637Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24248166787560829)
,p_button_sequence=>20
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'CREATE TABLES'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261127023915Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024310Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24248283082560830)
,p_button_sequence=>10
,p_button_name=>'DROP'
,p_static_id=>'drop'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'DROP TABLES'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261127023915Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024310Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24249663802560844)
,p_button_sequence=>40
,p_button_name=>'Exit'
,p_static_id=>'exit'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'EXIT'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261127035544Z')
,p_updated_on=>wwv_flow_imp.dz('20261127035544Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24248057950560828)
,p_button_sequence=>30
,p_button_name=>'POPULATE'
,p_static_id=>'populate'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'POPULATE TABLES'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261127023915Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024310Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24248557322560833)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create Tables'
,p_static_id=>'create-tables'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    proc_create_tables;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Creation failed.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(24248166787560829)
,p_process_success_message=>'Tables created.'
,p_internal_uid=>9696717513863224
,p_created_on=>wwv_flow_imp.dz('20261127024204Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024204Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24248520004560832)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Drop Tables'
,p_static_id=>'drop-tables'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    proc_drop_tables;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Drop failed.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(24248283082560830)
,p_process_success_message=>'Tables dropped.'
,p_internal_uid=>9696680195863223
,p_created_on=>wwv_flow_imp.dz('20261127024127Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024127Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24248718997560834)
,p_process_sequence=>30
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Populate Tables'
,p_static_id=>'populate-tables'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    proc_populate_tables;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Population failed.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(24248057950560828)
,p_process_success_message=>'Tables populated.'
,p_internal_uid=>9696879188863225
,p_created_on=>wwv_flow_imp.dz('20261127024244Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024244Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00040
begin
wwv_flow_imp_page.create_page(
 p_id=>40
,p_name=>'Person Form'
,p_alias=>'PERSON-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'Person Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24349452368505962)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24346294459505953)
,p_plug_name=>'Person Form'
,p_static_id=>'person-form'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PERSON'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24349841533505963)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24349452368505962)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24350410691505965)
,p_button_id=>wwv_flow_imp.id(24349841533505963)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24351657048505969)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24349452368505962)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P40_PERSON_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24350920716505968)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24349452368505962)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P40_PERSON_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24351262206505968)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24349452368505962)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P40_PERSON_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24347934896505958)
,p_name=>'P40_CONTACT_INFO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_item_source_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_prompt=>'Contact Info'
,p_source=>'CONTACT_INFO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24347107914505955)
,p_name=>'P40_FIRST_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_item_source_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_prompt=>'First Name'
,p_source=>'FIRST_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24347467209505957)
,p_name=>'P40_LAST_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_item_source_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_prompt=>'Last Name'
,p_source=>'LAST_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24346647634505954)
,p_name=>'P40_PERSON_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_item_source_plug_id=>wwv_flow_imp.id(24346294459505953)
,p_source=>'PERSON_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24352848956505972)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9801009147808363
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24352128894505970)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24346294459505953)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Person Form'
,p_static_id=>'initialize-form-person-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9800289085808361
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24352485430505971)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24346294459505953)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Person Form'
,p_static_id=>'process-form-person-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9800645621808362
,p_created_on=>wwv_flow_imp.dz('20261127024846Z')
,p_updated_on=>wwv_flow_imp.dz('20261127024846Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00043
begin
wwv_flow_imp_page.create_page(
 p_id=>43
,p_name=>'People'
,p_alias=>'PEOPLE'
,p_step_title=>'People'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127031404Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24394213408657393)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24389637393657373)
,p_plug_name=>'People'
,p_static_id=>'people'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PERSON'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031404Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24389683786657373)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:44:&APP_SESSION.::&DEBUG.:RP:P44_PERSON_ID:\#PERSON_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>9837843977959764
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031404Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24392098505657383)
,p_db_column_name=>'CONTACT_INFO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Contact Info'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24391284550657380)
,p_db_column_name=>'FIRST_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'First Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24391727064657382)
,p_db_column_name=>'LAST_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Last Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24390911552657378)
,p_db_column_name=>'PERSON_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Person ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24394779930657795)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PERSON_ID:FIRST_NAME:LAST_NAME:CONTACT_INFO'
,p_created_on=>wwv_flow_imp.dz('20261127031404Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031404Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24392531500657385)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24389637393657373)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:44:&APP_SESSION.::&DEBUG.:44::'
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24392852774657385)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24389637393657373)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24393263228657388)
,p_event_id=>wwv_flow_imp.id(24392852774657385)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24389637393657373)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031400Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031400Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00044
begin
wwv_flow_imp_page.create_page(
 p_id=>44
,p_name=>'Person Form'
,p_alias=>'PERSON-FORM1'
,p_page_mode=>'MODAL'
,p_step_title=>'Person Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127031358Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24385137677657238)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24381982004657230)
,p_plug_name=>'Person Form'
,p_static_id=>'person-form'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PERSON'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24385443790657239)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24385137677657238)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24386005218657240)
,p_button_id=>wwv_flow_imp.id(24385443790657239)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24387294815657243)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24385137677657238)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P44_PERSON_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24386505089657241)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24385137677657238)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P44_PERSON_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24386937405657242)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24385137677657238)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P44_PERSON_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24383497284657235)
,p_name=>'P44_CONTACT_INFO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_item_source_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_prompt=>'Contact Info'
,p_source=>'CONTACT_INFO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24382649017657233)
,p_name=>'P44_FIRST_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_item_source_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_prompt=>'First Name'
,p_source=>'FIRST_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24383135767657234)
,p_name=>'P44_LAST_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_item_source_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_prompt=>'Last Name'
,p_source=>'LAST_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24382290157657231)
,p_name=>'P44_PERSON_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_item_source_plug_id=>wwv_flow_imp.id(24381982004657230)
,p_source=>'PERSON_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24388449739657245)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9836609930959636
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24387683441657243)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24381982004657230)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Person Form'
,p_static_id=>'initialize-form-person-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9835843632959634
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24388043027657244)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24381982004657230)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Person Form'
,p_static_id=>'process-form-person-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9836203218959635
,p_created_on=>wwv_flow_imp.dz('20261127031359Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031359Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00046
begin
wwv_flow_imp_page.create_page(
 p_id=>46
,p_name=>'Department'
,p_alias=>'DEPARTMENT'
,p_step_title=>'Department'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127031614Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24407194555670420)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127031611Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031611Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24403048633670406)
,p_plug_name=>'Department'
,p_static_id=>'department'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DEPARTMENT'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261127031610Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031614Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24403169586670406)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:47:&APP_SESSION.::&DEBUG.:RP:P47_DEPARTMENT_ID:\#DEPARTMENT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>9851329777972797
,p_created_on=>wwv_flow_imp.dz('20261127031610Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031614Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24404377193670411)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Department ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031610Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031610Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24404753040670413)
,p_db_column_name=>'DEPARTMENT_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Department Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031610Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031610Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24405200118670415)
,p_db_column_name=>'FACULTY'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Faculty'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031610Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031610Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24407805610670800)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DEPARTMENT_ID:DEPARTMENT_NAME:FACULTY'
,p_created_on=>wwv_flow_imp.dz('20261127031614Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031614Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24405607028670416)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24403048633670406)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:47:&APP_SESSION.::&DEBUG.:47::'
,p_created_on=>wwv_flow_imp.dz('20261127031610Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031610Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24405959249670417)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24403048633670406)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261127031611Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031611Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24406332699670418)
,p_event_id=>wwv_flow_imp.id(24405959249670417)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24403048633670406)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031611Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031611Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00047
begin
wwv_flow_imp_page.create_page(
 p_id=>47
,p_name=>'Department Form'
,p_alias=>'DEPARTMENT-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'Department Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261204030149Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24398617992670270)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24396059949670264)
,p_plug_name=>'Department Form'
,p_static_id=>'department-form'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DEPARTMENT'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24398978629670271)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24398617992670270)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24399480964670272)
,p_button_id=>wwv_flow_imp.id(24398978629670271)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24400825497670274)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24398617992670270)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P47_DEPARTMENT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24400038144670273)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24398617992670270)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P47_DEPARTMENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24400375855670273)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24398617992670270)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P47_DEPARTMENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24396521250670265)
,p_name=>'P47_DEPARTMENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24396059949670264)
,p_item_source_plug_id=>wwv_flow_imp.id(24396059949670264)
,p_prompt=>'Department ID'
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261204030149Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24396857020670267)
,p_name=>'P47_DEPARTMENT_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24396059949670264)
,p_item_source_plug_id=>wwv_flow_imp.id(24396059949670264)
,p_prompt=>'Department Name'
,p_source=>'DEPARTMENT_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24397288957670268)
,p_name=>'P47_FACULTY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24396059949670264)
,p_item_source_plug_id=>wwv_flow_imp.id(24396059949670264)
,p_prompt=>'Faculty'
,p_source=>'FACULTY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24402018087670277)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9850178278972668
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24401218301670275)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24396059949670264)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Department Form'
,p_static_id=>'initialize-form-department-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9849378492972666
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24401621505670276)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24396059949670264)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Department Form'
,p_static_id=>'process-form-department-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9849781696972667
,p_created_on=>wwv_flow_imp.dz('20261127031609Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031609Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00048
begin
wwv_flow_imp_page.create_page(
 p_id=>48
,p_name=>'Course'
,p_alias=>'COURSE1'
,p_step_title=>'Course'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127032451Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24422746885676079)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24417814375676062)
,p_plug_name=>'Course'
,p_static_id=>'course'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'COURSE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032451Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24417860446676062)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:49:&APP_SESSION.::&DEBUG.:RP:P49_COURSE_CODE:\#COURSE_CODE#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>9866020637978453
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032451Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24419060561676067)
,p_db_column_name=>'COURSE_CODE'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Course Code'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24419931380676071)
,p_db_column_name=>'COURSE_DESCRIPTION'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Course Description'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24419465243676069)
,p_db_column_name=>'COURSE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Course Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24420261188676072)
,p_db_column_name=>'CREDIT'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Credit'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24420710111676074)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Department'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24289482398329667)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24469982117722501)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'COURSE_CODE:COURSE_NAME:COURSE_DESCRIPTION:CREDIT:DEPARTMENT_ID'
,p_created_on=>wwv_flow_imp.dz('20261127032451Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032451Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24421082875676075)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24417814375676062)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:49:&APP_SESSION.::&DEBUG.:49::'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24421525871676076)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24417814375676062)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24421919981676077)
,p_event_id=>wwv_flow_imp.id(24421525871676076)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24417814375676062)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031707Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031707Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00049
begin
wwv_flow_imp_page.create_page(
 p_id=>49
,p_name=>'Course'
,p_alias=>'COURSE'
,p_page_mode=>'MODAL'
,p_step_title=>'Course'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127031705Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261204025118Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24413337180675930)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24409516783675921)
,p_plug_name=>'Course'
,p_static_id=>'course'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'COURSE'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24413711566675931)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24413337180675930)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24414162220675932)
,p_button_id=>wwv_flow_imp.id(24413711566675931)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24415533301675934)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24413337180675930)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P49_COURSE_CODE'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24414676224675933)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24413337180675930)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P49_COURSE_CODE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24415087114675934)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24413337180675930)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P49_COURSE_CODE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24409778220675922)
,p_name=>'P49_COURSE_CODE'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_item_source_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_prompt=>'Course Code'
,p_source=>'COURSE_CODE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261204025118Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24410611828675924)
,p_name=>'P49_COURSE_DESCRIPTION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_item_source_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_prompt=>'Course Description'
,p_source=>'COURSE_DESCRIPTION'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>500
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24410151697675923)
,p_name=>'P49_COURSE_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_item_source_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_prompt=>'Course Name'
,p_source=>'COURSE_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24410981179675925)
,p_name=>'P49_CREDIT'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_item_source_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_prompt=>'Credit'
,p_source=>'CREDIT'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24411418213675926)
,p_name=>'P49_DEPARTMENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_item_source_plug_id=>wwv_flow_imp.id(24409516783675921)
,p_prompt=>'Department Id'
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DEPARTMENT.DEPARTMENT_NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24416690293675937)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9864850484978328
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24415920679675935)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24409516783675921)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Course'
,p_static_id=>'initialize-form-course'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9864080870978326
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24416277553675936)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24409516783675921)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Course'
,p_static_id=>'process-form-course'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9864437744978327
,p_created_on=>wwv_flow_imp.dz('20261127031706Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031706Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>'Student'
,p_alias=>'STUDENT'
,p_step_title=>'Student'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24436759262678414)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031730Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24432229661678399)
,p_plug_name=>'Student'
,p_static_id=>'student'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.student_id,',
'       p.first_name || '' '' || p.last_name AS student_name,',
'       s.student_program,',
'       s.study_year,',
'       s.gpa',
'FROM STUDENT s',
'JOIN PERSON p ON p.person_id = s.student_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24432305753678399)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:RP:P51_STUDENT_ID:\#STUDENT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>9880465944980790
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249345672560841)
,p_db_column_name=>'GPA'
,p_display_order=>50
,p_column_identifier=>'K'
,p_column_label=>'Gpa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127032941Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249020823560837)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>10
,p_column_identifier=>'G'
,p_column_label=>'Student Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127032941Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249098314560838)
,p_db_column_name=>'STUDENT_NAME'
,p_display_order=>20
,p_column_identifier=>'H'
,p_column_label=>'Student Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127032941Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249156670560839)
,p_db_column_name=>'STUDENT_PROGRAM'
,p_display_order=>30
,p_column_identifier=>'I'
,p_column_label=>'Student Program'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127032941Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249282909560840)
,p_db_column_name=>'STUDY_YEAR'
,p_display_order=>40
,p_column_identifier=>'J'
,p_column_label=>'Study Year'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127032941Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24469466156722423)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STUDENT_ID:STUDENT_NAME:STUDENT_PROGRAM:STUDY_YEAR:GPA'
,p_created_on=>wwv_flow_imp.dz('20261127032451Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032941Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24435059924678411)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24432229661678399)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:51::'
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031730Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24435518862678411)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24432229661678399)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031730Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24435927776678412)
,p_event_id=>wwv_flow_imp.id(24435518862678411)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24432229661678399)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031730Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031730Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00051
begin
wwv_flow_imp_page.create_page(
 p_id=>51
,p_name=>'Student Form'
,p_alias=>'STUDENT-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'Student Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127032721Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24427655620678263)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24424452395678256)
,p_plug_name=>'Student Form'
,p_static_id=>'student-form'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'STUDENT'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24428076368678264)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24427655620678263)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24428542358678265)
,p_button_id=>wwv_flow_imp.id(24428076368678264)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24429876003678268)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24427655620678263)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P51_STUDENT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24429110285678266)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24427655620678263)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P51_STUDENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24429533759678267)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24427655620678263)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P51_STUDENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24426105926678260)
,p_name=>'P51_GPA'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_item_source_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_prompt=>'Gpa'
,p_source=>'GPA'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24424918770678257)
,p_name=>'P51_STUDENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_item_source_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_prompt=>'Student'
,p_source=>'STUDENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT first_name || '' '' || last_name AS display_value,',
'       person_id AS return_value',
'FROM PERSON',
'WHERE person_id NOT IN (SELECT student_id FROM STUDENT)',
'   OR person_id = :P51_STUDENT_ID',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Select Person - '
,p_cHeight=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127032721Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24425322784678258)
,p_name=>'P51_STUDENT_PROGRAM'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_item_source_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_prompt=>'Student Program'
,p_source=>'STUDENT_PROGRAM'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24425644160678259)
,p_name=>'P51_STUDY_YEAR'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_item_source_plug_id=>wwv_flow_imp.id(24424452395678256)
,p_prompt=>'Study Year'
,p_source=>'STUDY_YEAR'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24431127551678270)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9879287742980661
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24430275209678268)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24424452395678256)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Student Form'
,p_static_id=>'initialize-form-student-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9878435400980659
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24430716274678269)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24424452395678256)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Student Form'
,p_static_id=>'process-form-student-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9878876465980660
,p_created_on=>wwv_flow_imp.dz('20261127031729Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031729Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00052
begin
wwv_flow_imp_page.create_page(
 p_id=>52
,p_name=>'Instructor'
,p_alias=>'INSTRUCTOR'
,p_step_title=>'Instructor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127033344Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24448604660681352)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24444829695681340)
,p_plug_name=>'Instructor'
,p_static_id=>'instructor'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT i.instructor_id,',
'       p.first_name || '' '' || p.last_name AS instructor_name,',
'       d.department_name',
'FROM INSTRUCTOR i',
'JOIN PERSON p ON p.person_id = i.instructor_id',
'JOIN DEPARTMENT d ON d.department_id = i.department_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033344Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24444841146681340)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:53:&APP_SESSION.::&DEBUG.:RP:P53_INSTRUCTOR_ID:\#INSTRUCTOR_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>9893001337983731
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033344Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249629156560843)
,p_db_column_name=>'DEPARTMENT_NAME'
,p_display_order=>20
,p_column_identifier=>'D'
,p_column_label=>'Department Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127033344Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033344Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24446085141681345)
,p_db_column_name=>'INSTRUCTOR_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Instructor'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24249511883560842)
,p_db_column_name=>'INSTRUCTOR_NAME'
,p_display_order=>10
,p_column_identifier=>'C'
,p_column_label=>'Instructor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127033344Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033344Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24468980677722147)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'INSTRUCTOR_ID:INSTRUCTOR_NAME:DEPARTMENT_NAME'
,p_created_on=>wwv_flow_imp.dz('20261127032448Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033344Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24446910110681349)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24444829695681340)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:53:&APP_SESSION.::&DEBUG.:53::'
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24447312493681349)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24444829695681340)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24447688899681350)
,p_event_id=>wwv_flow_imp.id(24447312493681349)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24444829695681340)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031800Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031800Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00053
begin
wwv_flow_imp_page.create_page(
 p_id=>53
,p_name=>'Instructor Form'
,p_alias=>'INSTRUCTOR-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'Instructor Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127033551Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24440288596681205)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24438537931681201)
,p_plug_name=>'Instructor Form'
,p_static_id=>'instructor-form'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'INSTRUCTOR'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24440662822681206)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24440288596681205)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24441181289681207)
,p_button_id=>wwv_flow_imp.id(24440662822681206)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24442453249681209)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24440288596681205)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P53_INSTRUCTOR_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24441682364681208)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24440288596681205)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P53_INSTRUCTOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24442075274681209)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24440288596681205)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P53_INSTRUCTOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24439253508681203)
,p_name=>'P53_DEPARTMENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24438537931681201)
,p_item_source_plug_id=>wwv_flow_imp.id(24438537931681201)
,p_prompt=>'Department'
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT department_name AS display_value,',
'       department_id AS return_value',
'FROM DEPARTMENT',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033551Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24438886231681202)
,p_name=>'P53_INSTRUCTOR_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24438537931681201)
,p_item_source_plug_id=>wwv_flow_imp.id(24438537931681201)
,p_prompt=>'Form'
,p_source=>'INSTRUCTOR_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT first_name || '' '' || last_name AS display_value,',
'       person_id AS return_value',
'FROM PERSON',
'WHERE person_id NOT IN (SELECT instructor_id FROM INSTRUCTOR)',
'   OR person_id = :PXX_INSTRUCTOR_ID',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Select Person -'
,p_cHeight=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127033503Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24443653919681212)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9891814110983603
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24442856979681210)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24438537931681201)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Instructor Form'
,p_static_id=>'initialize-form-instructor-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9891017170983601
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24443245668681211)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24438537931681201)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Instructor Form'
,p_static_id=>'process-form-instructor-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9891405859983602
,p_created_on=>wwv_flow_imp.dz('20261127031758Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031758Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00054
begin
wwv_flow_imp_page.create_page(
 p_id=>54
,p_name=>'Enrollment'
,p_alias=>'ENROLLMENT'
,p_step_title=>'Enrollment'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127031839Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24467469272684949)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24144990860437158)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24461693765684929)
,p_plug_name=>'Enrollment'
,p_static_id=>'enrollment'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ENROLLMENT'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031839Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24461776084684929)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:55:&APP_SESSION.::&DEBUG.:RP:P55_ENROLLMENT_ID:\#ENROLLMENT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>9909936275987320
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031839Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24465376014684944)
,p_db_column_name=>'CREDIT_EARNED'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Credit Earned'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D0'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24464570968684941)
,p_db_column_name=>'ENROLLMENT_DATE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Enrollment Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24462951577684934)
,p_db_column_name=>'ENROLLMENT_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Enrollment ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24465006678684942)
,p_db_column_name=>'GRADE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Grade'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24463824793684938)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Section'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24226743569511221)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24464150528684939)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24463356765684936)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Student'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24226233859511218)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24468040634685304)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ENROLLMENT_ID:STUDENT_ID:SECTION_ID:STATUS:ENROLLMENT_DATE:GRADE:CREDIT_EARNED'
,p_created_on=>wwv_flow_imp.dz('20261127031839Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031839Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24465764898684945)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24461693765684929)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:55:&APP_SESSION.::&DEBUG.:55::'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24466178489684946)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24461693765684929)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24466591761684947)
,p_event_id=>wwv_flow_imp.id(24466178489684946)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24461693765684929)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031836Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031836Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_00055
begin
wwv_flow_imp_page.create_page(
 p_id=>55
,p_name=>'Enrollment Form'
,p_alias=>'ENROLLMENT-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'Enrollment Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24457207182684798)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24451893669684786)
,p_plug_name=>'Enrollment Form'
,p_static_id=>'enrollment-form'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ENROLLMENT'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24457590490684798)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24457207182684798)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24458073697684799)
,p_button_id=>wwv_flow_imp.id(24457590490684798)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24459433110684802)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24457207182684798)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P55_ENROLLMENT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24458573589684800)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24457207182684798)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P55_ENROLLMENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24458971905684801)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24457207182684798)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P55_ENROLLMENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24454642884684792)
,p_name=>'P55_CREDIT_EARNED'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_prompt=>'Credit Earned'
,p_source=>'CREDIT_EARNED'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24453913261684791)
,p_name=>'P55_ENROLLMENT_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_prompt=>'Enrollment Date'
,p_source=>'ENROLLMENT_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24452322668684787)
,p_name=>'P55_ENROLLMENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_source=>'ENROLLMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24454246003684792)
,p_name=>'P55_GRADE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_prompt=>'Grade'
,p_source=>'GRADE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>5
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24453072733684789)
,p_name=>'P55_SECTION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_prompt=>'Section Id'
,p_source=>'SECTION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'COURSE_SECTION.COURSE_CODE'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24453491026684790)
,p_name=>'P55_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24452724055684788)
,p_name=>'P55_STUDENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_item_source_plug_id=>wwv_flow_imp.id(24451893669684786)
,p_prompt=>'Student Id'
,p_source=>'STUDENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'STUDENT.STUDENT_PROGRAM'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24460594831684804)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9908755022987195
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24459803227684803)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24451893669684786)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Enrollment Form'
,p_static_id=>'initialize-form-enrollment-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>9907963418987194
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24460234064684803)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24451893669684786)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Enrollment Form'
,p_static_id=>'process-form-enrollment-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9908394255987194
,p_created_on=>wwv_flow_imp.dz('20261127031834Z')
,p_updated_on=>wwv_flow_imp.dz('20261127031834Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'EnrollIQ - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2102634289808461002
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24150772386437301)
,p_plug_name=>'EnrollIQ'
,p_static_id=>'university-enrollment-system'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2675634334296186762
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24152287795437320)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24150772386437301)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24151657309437315)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24150772386437301)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24152051850437319)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24150772386437301)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24151298286437313)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24150772386437301)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261126235039Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235039Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24156344360437332)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9604504551739723
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24155955222437331)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>9604115413739722
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24152738903437322)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9600899094739713
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24153723857437327)
,p_page_process_id=>wwv_flow_imp.id(24152738903437322)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24154183903437328)
,p_page_process_id=>wwv_flow_imp.id(24152738903437322)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24153205122437325)
,p_page_process_id=>wwv_flow_imp.id(24152738903437322)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24154599144437329)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9602759335739720
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24155631996437330)
,p_page_process_id=>wwv_flow_imp.id(24154599144437329)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24155110652437330)
,p_page_process_id=>wwv_flow_imp.id(24154599144437329)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261126235040Z')
,p_updated_on=>wwv_flow_imp.dz('20261126235040Z')
,p_created_by=>'CPS510_ADMIN'
,p_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/deployment/definition
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(24271878078903508)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261127010821Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261218232243Z')
,p_created_by=>'CPS510_ADMIN'
,p_last_updated_by=>'CPS510_ADMIN'
);
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
