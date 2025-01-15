-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Дек 31 2024 г., 15:07
-- Версия сервера: 8.0.30
-- Версия PHP: 8.0.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `prostogram`
--

-- --------------------------------------------------------

--
-- Структура таблицы `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(5, '2014_10_12_000000_create_users_table', 1),
(6, '2014_10_12_100000_create_password_resets_table', 1),
(7, '2019_08_19_000000_create_failed_jobs_table', 1),
(8, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(12, '2024_12_27_080518_create_photos_table', 2),
(13, '2024_12_27_081433_create_visitors_table', 2);

-- --------------------------------------------------------

--
-- Структура таблицы `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `photos`
--

CREATE TABLE `photos` (
  `id` bigint UNSIGNED NOT NULL,
  `img` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `visitors_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `photos`
--

INSERT INTO `photos` (`id`, `img`, `visitors_id`, `created_at`, `updated_at`, `comment`) VALUES
(45, 'images/qvnK929G21Ebu9SxOGMYh3zpbAHbTyKc4kHZx7ed.webp', 39, '2024-12-31 08:41:17', '2024-12-31 08:41:17', 'Это мои друзья: @gena, @vlad, @sveta'),
(46, 'images/0cqdpajqGg0z4IVS67ETOjQQDm7blW5w0DfKCP5x.webp', 40, '2024-12-31 08:42:34', '2024-12-31 08:42:34', 'Это мои друзья: @vlad, @sveta, @Pasa, @Sasha'),
(47, 'images/FkjsuH1BNewECTuTPfDsbl9htXSYrnkGAo7NOKAG.webp', 44, '2024-12-31 08:43:47', '2024-12-31 08:43:47', 'Здесь @Masha'),
(48, 'images/LDA7qVkCbrXKJiy3WB97m7Pt7bjtoBT3CXgfvsTM.webp', 44, '2024-12-31 08:45:40', '2024-12-31 08:45:40', 'Здесь никого нет'),
(49, 'images/AFYmdacLPyojdu4KzMN9R81zcXAZWKI0601ycgOy.jpg', 42, '2024-12-31 08:46:16', '2024-12-31 08:46:16', 'Это @Dasha921'),
(50, 'images/EDwnhvIZlrZcT6zIzN63I2kxq1PfiAdo8nnERA1G.webp', 42, '2024-12-31 08:47:40', '2024-12-31 08:47:40', '@gena, @vlad, @Dasha921'),
(51, 'images/FaboijfNa12cxLh7PxSxEoAR3xkE2fs4vylgalSx.png', 46, '2024-12-31 08:48:12', '2024-12-31 08:48:12', '@Sveta'),
(52, 'images/6kDpCW7LrHizqW7j8bvxGfm4M7dsI0Iq5KHu64jh.webp', 39, '2024-12-31 08:49:39', '2024-12-31 08:49:39', 'И снова @Pasha'),
(53, 'images/aCFcIt7yXK8ecGCt3Q461cyXlXtVJVBkAsVzDdrA.webp', 47, '2024-12-31 08:54:04', '2024-12-31 08:54:04', 'Это мои друзья: @Dasha921, Это мои друзья @Masha, @sveta.  Это мои друзья'),
(54, 'images/Au02jQ2aSZ2ti08Lk85AY1Pm0kUVsmFzxAmidQDm.webp', 40, '2024-12-31 08:56:12', '2024-12-31 08:56:12', 'Это мои друзья  @Vlad и @Serega'),
(55, 'images/NEJGypPxPsmvEzgisB6PA7sVAODtJ6v2LchVy323.webp', 42, '2024-12-31 08:57:49', '2024-12-31 08:57:49', 'Это мои друзья: @gena, @vlad, @Serega'),
(56, 'images/QJep0wHSY2UlYjhSSLAce66NatA09gKm036fizeN.webp', 45, '2024-12-31 08:58:53', '2024-12-31 08:58:53', '@Dasha921'),
(57, 'images/yXwb1luhno9Goztt6PWaYa2aVsxnaJ7nbv83Ocwp.webp', 41, '2024-12-31 09:02:05', '2024-12-31 09:02:05', 'Это мои друзья: @gena, @Serega, @sveta Это мои друзья: @Sasha, @Dasha921, @Masha ');

-- --------------------------------------------------------

--
-- Структура таблицы `photo_visitor`
--

CREATE TABLE `photo_visitor` (
  `photo_id` bigint UNSIGNED NOT NULL,
  `visitor_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `photo_visitor`
--

INSERT INTO `photo_visitor` (`photo_id`, `visitor_id`) VALUES
(45, 40),
(45, 41),
(45, 42),
(46, 41),
(46, 42),
(46, 43),
(46, 44),
(47, 45),
(49, 46),
(50, 40),
(50, 41),
(50, 46),
(51, 42),
(52, 47),
(53, 42),
(53, 45),
(53, 46),
(54, 41),
(54, 48),
(55, 40),
(55, 41),
(55, 48),
(56, 46),
(57, 40),
(57, 42),
(57, 44),
(57, 45),
(57, 46),
(57, 48);

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `name`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Vitaly', NULL, NULL, NULL),
(2, 'Dima', NULL, NULL, NULL),
(3, 'Pasha', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `visitors`
--

CREATE TABLE `visitors` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `visitors`
--

INSERT INTO `visitors` (`id`, `name`, `created_at`, `updated_at`) VALUES
(39, 'FirstVisitor', '2024-12-31 08:32:36', '2024-12-31 08:32:36'),
(40, 'Gena', '2024-12-31 08:39:44', '2024-12-31 08:39:44'),
(41, 'Vlad', '2024-12-31 08:39:44', '2024-12-31 08:39:44'),
(42, 'Sveta', '2024-12-31 08:39:44', '2024-12-31 08:39:44'),
(43, 'Pasa', '2024-12-31 08:42:34', '2024-12-31 08:42:34'),
(44, 'Sasha', '2024-12-31 08:42:34', '2024-12-31 08:42:34'),
(45, 'Masha', '2024-12-31 08:43:47', '2024-12-31 08:43:47'),
(46, 'Dasha921', '2024-12-31 08:46:16', '2024-12-31 08:46:16'),
(47, 'Pasha', '2024-12-31 08:49:39', '2024-12-31 08:49:39'),
(48, 'Serega', '2024-12-31 08:56:12', '2024-12-31 08:56:12');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Индексы таблицы `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Индексы таблицы `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Индексы таблицы `photos`
--
ALTER TABLE `photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `photos_visitors_id_fk` (`visitors_id`);

--
-- Индексы таблицы `photo_visitor`
--
ALTER TABLE `photo_visitor`
  ADD PRIMARY KEY (`photo_id`,`visitor_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT для таблицы `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `photos`
--
ALTER TABLE `photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `photos`
--
ALTER TABLE `photos`
  ADD CONSTRAINT `photos_visitors_id_fk` FOREIGN KEY (`visitors_id`) REFERENCES `visitors` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
