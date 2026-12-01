# defold-rustore

Официальные расширения RuStore SDK для Defold (Pay, Review, AppUpdate), упакованные как Defold-библиотека.

RuStore распространяет плагины архивами, которые нужно распаковать в корень проекта
(https://gitflic.ru/project/rustore/rustore-defold-pay, …-review, …-appupdate). Тогда нативный код попадает во все сборки
проекта. Здесь те же папки без изменений, но подключаются зависимостью — только в нужную сборку:

```
[project]
dependencies#N = https://github.com/seliseev/defold-rustore/archive/refs/tags/<tag>.zip
```

| Папка | Источник | Версия SDK |
|---|---|---|
| `extension_rustore_core` | rustore-defold-pay 11.2.0 (одинаковая в review 10.5.2) | core 10.5.0 |
| `extension_rustore_pay` | https://gitflic.ru/project/rustore/rustore-defold-pay, релиз 11.2.0 | `ru.rustore.sdk:pay:11.2.0` |
| `extension_rustore_review` | https://gitflic.ru/project/rustore/rustore-defold-review, релиз 10.5.2 | `ru.rustore.sdk:review:10.5.2` |
| `extension_rustore_appupdate` | https://gitflic.ru/project/rustore/rustore-defold-appupdate, релиз 10.5.2 | `ru.rustore.sdk:appupdate:10.5.2` |

Нужен Defold 1.12.1+. Только Android: на других платформах таблицы `rustorecore`, `rustorepay`, `rustorereview`, `rustoreappupdate`
пустые — проверяйте наличие функций перед вызовом.

## Что нужно в проекте для платежей (Pay SDK)

Плагин не мержит свой манифест, а требует собственный шаблон `[android] manifest` с deeplink-активити
и meta-data — образец: `extension_rustore_pay/manifests/android/ExtendedAndroidManifest.xml`. Значения задаются
строковыми ресурсами (через `bundle_resources`, `res/android/res/values/*.xml`):

```xml
<string name="rustore_PayClientSettings_consoleApplicationId" translatable="false">ID из console.rustore.ru/apps/ID</string>
<string name="rustore_PayClientSettings_internalConfigKey" translatable="false">defold</string>
<string name="rustore_PayClientSettings_deeplinkScheme" translatable="false">схема deeplink</string>
```

Документация: https://www.rustore.ru/help/sdk/pay/defold, https://www.rustore.ru/help/sdk/reviews-ratings/defold,
https://www.rustore.ru/help/sdk/updates/defold (AppUpdate не требует настроек в проекте)

## Обновление

Скачать `extension_rustore_*.zip` из релизов на GitFlic (не «Код → Скачать»: jar лежат в Git LFS), заменить папки
целиком, обновить таблицу выше, поставить новый тег.

Лицензия — MIT (RuStore), см. `LICENSE`.
