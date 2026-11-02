INSERT INTO public.platforms
	(id, version, created, updated, name, global_id, sync_forced)
VALUES 
	(5, 1, now(), now(), 'MAC', gen_random_uuid(), false),
	(4, 1, now(), now(), 'WIN', gen_random_uuid(), false),
	(3, 1, now(), now(), 'IOS', gen_random_uuid(), false),
	(2, 1, now(), now(), 'ANDROID', gen_random_uuid(), false),
	(1, 1, now(), now(), 'WEB', gen_random_uuid(), false);

INSERT INTO public.clients
	(id, version, created, updated, name, latest_version_id, global_id, sync_forced)
VALUES 
	(12, 1, now(), now(), 'MAUI$MAC', null, gen_random_uuid(), false),
	(11, 1, now(), now(), 'MAUI$WIN', null, gen_random_uuid(), false),
	(10, 1, now(), now(), 'MAUI$WEB', null, gen_random_uuid(), false),
	(9, 1, now(), now(), 'MAUI$IOS', null, gen_random_uuid(), false),
	(8, 1, now(), now(), 'MAUI$AND', null, gen_random_uuid(), false),
	(7, 1, now(), now(), 'KMP$MAC', null, gen_random_uuid(), false),
	(6, 1, now(), now(), 'KMP$WIN', null, gen_random_uuid(), false),
	(5, 1, now(), now(), 'KMP$WEB', null, gen_random_uuid(), false),
	(4, 1, now(), now(), 'KMP$IOS', null, gen_random_uuid(), false),
	(3, 1, now(), now(), 'KMP$AND', null, gen_random_uuid(), false),
	(2, 1, now(), now(), 'ADMIN', null, gen_random_uuid(), false),
	(1, 1, now(), now(), 'SWAGGER', null, gen_random_uuid(), false);

INSERT INTO 
	public.client_platforms (id, Version, created, updated, client_id, platform_id, global_id, sync_forced)
VALUES
	(12, 1, now(), now(), 12, 5, gen_random_uuid(), false),
	(11, 1, now(), now(), 11, 4, gen_random_uuid(), false),
	(10, 1, now(), now(), 10, 1, gen_random_uuid(), false),
	(9, 1, now(), now(), 9, 3, gen_random_uuid(), false),
	(8, 1, now(), now(), 8, 2, gen_random_uuid(), false),
	(7, 1, now(), now(), 7, 5, gen_random_uuid(), false),
	(6, 1, now(), now(), 6, 4, gen_random_uuid(), false),
	(5, 1, now(), now(), 5, 1, gen_random_uuid(), false),
	(4, 1, now(), now(), 4, 3, gen_random_uuid(), false),
	(3, 1, now(), now(), 3, 2, gen_random_uuid(), false),
	(2, 1, now(), now(), 2, 1, gen_random_uuid(), false),
	(1, 1, now(), now(), 1, 1, gen_random_uuid(), false);

INSERT INTO public.client_versions
	(id, version, released, deprecation, expiration, created, updated, client_id, version_code, version_number, version_key, download_link, changes, global_id, sync_forced)
VALUES 
	(12, 1, now(), null, null, now(), now(), 12, '_', 1, 'MAUI$MAC#1', '', '', gen_random_uuid(), false),
	(11, 1, now(), null, null, now(), now(), 11, '_', 1, 'MAUI$WIN#1', '', '', gen_random_uuid(), false),
	(10, 1, now(), null, null, now(), now(), 10, '_', 1, 'MAUI$WEB#1', '', '', gen_random_uuid(), false),
	(9, 1, now(), null, null, now(), now(), 9, '_', 1, 'MAUI$IOS#1', '', '', gen_random_uuid(), false),
	(8, 1, now(), null, null, now(), now(), 8, '_', 1, 'MAUI$AND#1', '', '', gen_random_uuid(), false),
	(7, 1, now(), null, null, now(), now(), 7, '_', 1, 'KMP$MAC#1', '', '', gen_random_uuid(), false),
	(6, 1, now(), null, null, now(), now(), 6, '_', 1, 'KMP$WIN#1', '', '', gen_random_uuid(), false),
	(5, 1, now(), null, null, now(), now(), 5, '_', 1, 'KMP$WEB#1', '', '', gen_random_uuid(), false),
	(4, 1, now(), null, null, now(), now(), 4, '_', 1, 'KMP$IOS#1', '', '', gen_random_uuid(), false),
	(3, 1, now(), null, null, now(), now(), 3, '_', 1, 'KMP$AND#1', '', '', gen_random_uuid(), false),
	(2, 1, now(), null, null, now(), now(), 2, '_', 1, 'ADMIN#1', '', '', gen_random_uuid(), false),
	(1, 1, now(), null, null, now(), now(), 1, '_', 1, 'SWAGGER#1', '', '', gen_random_uuid(), false);

INSERT INTO public.endpoints_version_clients(
	id, version, created, updated, endpoints_version, client_version_id, global_id, sync_forced)
VALUES 
	(12, 1, now(), now(), 1, 12, gen_random_uuid(), false),
	(11, 1, now(), now(), 1, 11, gen_random_uuid(), false),
	(10, 1, now(), now(), 1, 10, gen_random_uuid(), false),
	(9, 1, now(), now(), 1, 9, gen_random_uuid(), false),
	(8, 1, now(), now(), 1, 8, gen_random_uuid(), false),
	(7, 1, now(), now(), 1, 7, gen_random_uuid(), false),
	(6, 1, now(), now(), 1, 6, gen_random_uuid(), false),
	(5, 1, now(), now(), 1, 5, gen_random_uuid(), false),
	(4, 1, now(), now(), 1, 4, gen_random_uuid(), false),
	(3, 1, now(), now(), 1, 3, gen_random_uuid(), false),
	(2, 1, now(), now(), 1, 2, gen_random_uuid(), false),
	(1, 1, now(), now(), 1, 1, gen_random_uuid(), false);

UPDATE public.clients SET latest_version_id = 1 WHERE id= 1;
UPDATE public.clients SET latest_version_id = 2 WHERE id= 2;
UPDATE public.clients SET latest_version_id = 3 WHERE id= 3;
UPDATE public.clients SET latest_version_id = 4 WHERE id= 4;
UPDATE public.clients SET latest_version_id = 5 WHERE id= 5;
UPDATE public.clients SET latest_version_id = 6 WHERE id= 6;
UPDATE public.clients SET latest_version_id = 7 WHERE id= 7;
UPDATE public.clients SET latest_version_id = 8 WHERE id= 8;
UPDATE public.clients SET latest_version_id = 9 WHERE id= 9;
UPDATE public.clients SET latest_version_id = 10 WHERE id= 10;
UPDATE public.clients SET latest_version_id = 11 WHERE id= 11;
UPDATE public.clients SET latest_version_id = 12 WHERE id= 12;

INSERT INTO public.file_patterns
	(id, version, created, updated, key, entity_type, property_name, extensions, max_length, authorization_expression, download_mode, global_id, sync_forced)
	VALUES (1, 1, now(), now(), 'BankEnterpriseEntity.Logo', 'BankEnterpriseEntity', 'Logo', 'jpg|jpeg|png|gif|webp|bmp|avif|apng|tif|tiff|jfif|heic|heif|jxl', 10*1000*1000, '', 'Direct', gen_random_uuid(), false);

INSERT INTO public.bank_enterprises(
	id, version, created, updated, name, bic, logo_id, order_index, global_id, sync_forced)
	VALUES (1, 1, now(), now(), 'FaraBank', 'BIC', null, 1, gen_random_uuid(), false);

INSERT INTO public.currencies
	(id, version, created, updated, key, enabled, flag, symbol, order_index, global_id, sync_forced)
VALUES 
	(6, 1, now(), now(), 'CNY', true, '🇨🇳', '¥', 6, gen_random_uuid(), false),
	(5, 1, now(), now(), 'JPY', true, '🇯🇵', '¥', 5, gen_random_uuid(), false),
	(4, 1, now(), now(), 'GBP', true, '🇬🇧', '£', 4, gen_random_uuid(), false),
	(3, 1, now(), now(), 'EUR', true, '🇪🇺', '€', 3, gen_random_uuid(), false),
	(2, 1, now(), now(), 'USD', true, '🇺🇸', '$', 2, gen_random_uuid(), false),
	(1, 1, now(), now(), 'IRR', true, '🇮🇷', '﷼', 1, gen_random_uuid(), false);

INSERT INTO public.localized_resources (
    id, version, created, updated, entity_class, entity_global_id,
    key, culture, value, global_id, sync_forced
)
SELECT
    v.id, 1, now(), now(), 'Currency', c.global_id, 'Name', 'en-US', v.name, gen_random_uuid(), false
FROM (VALUES
    (6, 'CNY', 'Chinese Yuan'),
    (5, 'JPY', 'Japanese Yen'),
    (4, 'GBP', 'British Pound'),
    (3, 'EUR', 'Euro'),
    (2, 'USD', 'US Dollar'),
    (1, 'IRR', 'Iranian Rial')
) AS v(id, key, name)
JOIN public.currencies c ON c.key = v.key;