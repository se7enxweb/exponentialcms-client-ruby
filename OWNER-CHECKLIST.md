# Owner checklist: RubyGems for exponentialcms-client

The release workflow (`.github/workflows/release.yml`) already turns every tag `v<version>` into a GitHub release with
the gem attached. RubyGems uses **trusted publishing**: GitHub Actions proves to rubygems.org which repository and
workflow is asking (OIDC), so no API key is stored anywhere. The gem does not exist on RubyGems yet; a *pending*
trusted publisher reserves it for this workflow, and the first publish creates it.

Nothing was created on anyone's behalf: no account, no key, no publisher.

## 1. Add the pending trusted publisher (rubygems.org)

Signed in to <https://rubygems.org> with the account that is to own the gem (multi-factor authentication on):

1. The avatar menu, **Settings**, then **Trusted Publishers**
   (<https://rubygems.org/profile/oidc/pending_trusted_publishers>), **Create**.
2. Fill in exactly:

   | Field | Value |
   |---|---|
   | RubyGem name | `exponentialcms-client` |
   | Trusted publisher type | GitHub Actions |
   | Repository owner | `se7enxweb` |
   | Repository name | `exponentialcms-client-ruby` |
   | Workflow filename | `release.yml` |
   | Environment | (empty) |

3. **Create Pending trusted publisher**. A pending publisher can expire when it is not used (rubygems.org shows
   when), so do steps 2 and 3 right after.

## 2. Switch the publish job on

GitHub, se7enxweb/exponentialcms-client-ruby, **Settings**, **Secrets and variables**, **Actions**, **Variables**,
**New repository variable**: `RUBYGEMS_TRUSTED_PUBLISHING` = `true`.

## 3. Publish the versions released before

Actions, **Release**, **Run workflow**, tag `v0.0.1` (and every later tag released before step 2). The GitHub job sees
the release exists and leaves it unchanged; the RubyGems job (`rubygems/release-gem`, `id-token: write`) builds the
gem from the tag and pushes it. It never pushes a version that is on RubyGems already. The gem then shows on
<https://rubygems.org/gems/exponentialcms-client>; the pending publisher becomes the gem's trusted publisher, and
every later tag is published by itself.

## Afterwards

- Add co-owners on rubygems.org (the gem's page, **Ownership**) as needed; each needs MFA (the gemspec sets
  `rubygems_mfa_required`).
