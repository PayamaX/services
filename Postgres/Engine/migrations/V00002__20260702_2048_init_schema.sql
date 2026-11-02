create table authorization_role_permissions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	role varchar(255) not null,
	permission varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (role, permission)
);

create table bank_accounts (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	balance_last_update timestamp,
	created timestamp not null,
	updated timestamp not null,
	currency_id int8 not null,
	helper_name varchar(255),
	holder_name varchar(255),
	balance_signed decimal(19, 5) not null,
	balance_absolute decimal(19, 5) not null,
	number varchar(255),
	iban varchar(255) not null,
	customer_id varchar(255),
	comment varchar(255),
	bank_enterprise_id int8 not null,
	owner_global_id uuid not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table bank_enterprises (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	name varchar(255) not null,
	bic varchar(255) not null,
	logo_id int8,
	order_index int4 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table clients (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	name varchar(255) not null,
	latest_version_id int8,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (name)
);

create table client_platforms (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	client_id int8 not null,
	platform_id int8 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (client_id, platform_id)
);

create table client_versions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	released timestamp not null,
	deprecation timestamp,
	expiration timestamp,
	created timestamp not null,
	updated timestamp not null,
	client_id int8 not null,
	version_code varchar(255) not null,
	version_number int4 not null,
	version_key varchar(255) not null,
	download_link varchar(255) not null,
	changes varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (client_id, version_code),
	unique (client_id, version_number),
	unique (version_key)
);

create table currencies (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	key varchar(255) not null,
	enabled boolean not null,
	flag varchar(255) not null,
	symbol varchar(255) not null,
	order_index int4 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table endpoints_version_clients (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	endpoints_version int4 not null,
	client_version_id int8 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (endpoints_version, client_version_id)
);

create table files (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	last_downloaded timestamp,
	created timestamp not null,
	updated timestamp not null,
	version_global_id uuid not null,
	version_permanent_url varchar(255),
	custom_url varchar(255),
	bucket varchar(255) not null,
	pattern_id int8 not null,
	entity_global_id uuid not null,
	file_name varchar(255) not null,
	title varchar(255) not null,
	description varchar(255) not null,
	owner_global_id uuid,
	uploader_id uuid not null,
	downloads_count int8 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (pattern_id, entity_global_id)
);

create table file_patterns (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	key varchar(255) not null unique,
	entity_type varchar(255) not null,
	property_name varchar(255) not null,
	extensions varchar(255) not null,
	max_length int8 not null,
	authorization_expression varchar(255) not null,
	download_mode varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table file_versions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	file_id int8 not null,
	extension varchar(255) not null,
	mime_type varchar(255) not null,
	bytes_count int8 not null,
	sha512 varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table file_version_properties (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	file_version_id int8 not null,
	key varchar(255) not null,
	value varchar(255) not null,
	position int4 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (file_version_id, key)
);

create table localized_resources (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	entity_class varchar(255) not null,
	entity_global_id uuid not null,
	key varchar(255) not null,
	culture varchar(50) not null,
	value varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table platforms (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	name varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (name)
);

create table transactions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	picture_id int8,
	owner_global_id uuid not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table audit.transactions_revisions (
	id BIGINT not null,
	REV int4 not null,
	REVTYPE int2 not null,
	owner_global_id uuid,
	OwnerGlobalID_Modified boolean,
	picture_id BIGINT,
	Picture_Modified boolean,
	primary key (id, REV)
);

create table audit.file_version_properties_revisions (
	id BIGINT not null,
	REV int4 not null,
	REVTYPE int2 not null,
	key varchar(255),
	Key_Modified boolean,
	value varchar(255),
	Value_Modified boolean,
	position int4,
	Position_Modified boolean,
	file_version_id BIGINT,
	FileVersion_Modified boolean,
	primary key (id, REV)
);

create table audit.file_versions_revisions (
	id BIGINT not null,
	REV int4 not null,
	REVTYPE int2 not null,
	extension varchar(255),
	Extension_Modified boolean,
	mime_type varchar(255),
	MimeType_Modified boolean,
	bytes_count int8,
	BytesCount_Modified boolean,
	sha512 varchar(255),
	SHA512_Modified boolean,
	file_id BIGINT,
	File_Modified boolean,
	Properties_Modified boolean,
	primary key (id, REV)
);

create table audit.files_revisions (
	id BIGINT not null,
	REV int4 not null,
	REVTYPE int2 not null,
	last_downloaded timestamp,
	LastDownloaded_Modified boolean,
	version_global_id uuid,
	VersionGlobalID_Modified boolean,
	version_permanent_url varchar(255),
	VersionPermanentUrl_Modified boolean,
	custom_url varchar(255),
	CustomUrl_Modified boolean,
	bucket varchar(255),
	Bucket_Modified boolean,
	entity_global_id uuid,
	EntityGlobalID_Modified boolean,
	file_name varchar(255),
	FileName_Modified boolean,
	title varchar(255),
	Title_Modified boolean,
	description varchar(255),
	Description_Modified boolean,
	owner_global_id uuid,
	OwnerGlobalID_Modified boolean,
	uploader_id uuid,
	UploaderID_Modified boolean,
	downloads_count int8,
	DownloadsCount_Modified boolean,
	pattern_id BIGINT,
	Pattern_Modified boolean,
	Versions_Modified boolean,
	primary key (id, REV)
);

create table audit.REVINFO (
	REV serial,
	REVTSTMP timestamp,
	primary key (REV)
);

alter table
	bank_accounts
add
	constraint FK_FDA74A2D foreign key (currency_id) references currencies;

alter table
	bank_accounts
add
	constraint FK_8EE01756 foreign key (bank_enterprise_id) references bank_enterprises;

alter table
	bank_enterprises
add
	constraint FK_80187FE8 foreign key (logo_id) references files;

alter table
	clients
add
	constraint FK_68B4B6F2 foreign key (latest_version_id) references client_versions;

alter table
	client_platforms
add
	constraint FK_6AD936A1 foreign key (client_id) references clients;

alter table
	client_platforms
add
	constraint FK_A7C2A245 foreign key (platform_id) references platforms;

alter table
	client_versions
add
	constraint FK_8A733FA6 foreign key (client_id) references clients;

alter table
	endpoints_version_clients
add
	constraint FK_C2FB3FCD foreign key (client_version_id) references client_versions;

create index files__version_global_id on files (version_global_id);

alter table
	files
add
	constraint FK_EAE00B32 foreign key (pattern_id) references file_patterns;

create index file_versions__file on file_versions (file_id);

alter table
	file_versions
add
	constraint FK_5170269D foreign key (file_id) references files;

create index file_version_properties__file_version on file_version_properties (file_version_id);

alter table
	file_version_properties
add
	constraint FK_218FA428 foreign key (file_version_id) references file_versions;

alter table
	transactions
add
	constraint FK_7124626F foreign key (picture_id) references files;

alter table
	audit.transactions_revisions
add
	constraint FK_B258E5A8 foreign key (REV) references audit.REVINFO;

alter table
	audit.file_version_properties_revisions
add
	constraint FK_1E47D03D foreign key (REV) references audit.REVINFO;

alter table
	audit.file_versions_revisions
add
	constraint FK_93560DD foreign key (REV) references audit.REVINFO;

alter table
	audit.files_revisions
add
	constraint FK_EF80983B foreign key (REV) references audit.REVINFO;