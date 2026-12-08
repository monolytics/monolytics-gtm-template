___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Monolytics – Session Replay \u0026 Surveys",
  "categories": [
    "SESSION_RECORDING",
    "HEAT_MAP",
    "ANALYTICS"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Monolytics",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAIAAABt+uBvAAAD7klEQVR4nOzbzSuscRQH8DM3IgoLxWJGLERZUxbqxortDP8Cys5O2bKVPUvJ61IpL6UobEksyMjLQqFomplm7ml0NV1mzsxzzu/l1vms5uU3Q99+55mZ7zxTkc1mQRX2C1RRGhBBAyJoQAQNiKABETQgggZE0IAIGhBBAyJoQAQNiKABETQgggZE0IAIGhBBAyJoQAQNiKABETQggl8BPT09PT8/g09CXn1xGIvF6uvrFxYWwBsV4I2lpaXd3V28MDQ0FI1GwQ++7KDHx8fe3t7X11e8jJvo6OioubkZPODLMWhiYuIzHYQX8Cr4wYuAFhcXP4frC17FG8ED7kfs+vq6r6/v4+Pjn9tramoODg7a2trAKcc7KJPJjI2NfU8H4Y14Fy4ApxwHND8/f3JyUuhevAsXgFMuR+zs7Ky/vz+VShVZU1lZicejrq4ucMTZDkomk6Ojo8XTQbgAl+FicMRZQLOzs+fn56WsxGW4GBxxM2LHx8eDg4Ol/+lQKLS1tdXT0wPWOQjo/f0dX9dvbm7KeRC0trbiq35tbS3Y5WDEpqeny00H4UPwgWCd7R20s7MzPDwMQa2urg4MDIBFVgN6eXnBT6RY+kBQTU1N+Dm2oaEBbLE6YpOTk5x0INeo4ZOARfYCWl9f39zcBDZ8EnwqsMXSiOXXPXw2CyNLOyi/7uGzWRjZCOh73cNnrTAyPmKF6h4+O4WR2R1UpO7hs1MYmQ2oeN3DZ6EwMjhipdQ9fKYLI1M7qMS6h890YWQqoNLrHj6jhZGRESu37uEzVxjJBxSs7uEzVBjJj1iwuofPUGEkvIOYdQ+feGEkGRC/7uETL4wkR4xf9/DhPzA1NQVyxAKSqnv4lpeXcdJBiMyIydY9fIKDJrODZOsePsFmViCgr1PnvCLVzHJHzLfhyifSzHJ3kG/DlU+kmWUFZKJLlcVvZoOPmLkuVRazmQ24g4x2qbKYzWzAgEx3qbI4zWzAM+3/i72TL3DlGPwYhPXCzMzM2toa+C0ajWIN0tLSAoFw3wddXFzMzc1tbGyk02nwSVVV1cjIyPj4eGdnJzDIfBZ7eHjAV9OVlZV4PA6uRSIRjAab/MbGRmATLszwnStWVtvb2/f392BXOBzGIjwWi3V3d4McU9+LXV5e7u/v7+3tYWRvb29gRl1dHX7Q+Z3T0dEBBtg4/eX09BTfqh0eHl5dXd3e3gIPHm7b29sxF3ybKrtZfuTgLFc8Tt3d3cX/wsuJROLHldXV1Tg4kRzMJZwDdvn1k0wP6a+eCRoQQQMiaEAEDYigARE0IIIGRNCACBoQQQMiaEAEDYigARE0IIIGRNCACBoQQQMi/AEAAP//Y80auQAAAAZJREFUAwD0zDsW77Xf0wAAAABJRU5ErkJggg\u003d\u003d"
  },
  "description": "Installs the Monolytics tracker: session recording, heatmaps and surveys. Enter the domain code from your Monolytics site settings. Docs and support: https://monolytics.app, support@monolytics.app",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "domainCode",
    "displayName": "Domain code",
    "simpleValueType": true,
    "alwaysInSummary": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "help": "The domain code of your site in Monolytics. Open the site in Monolytics and choose Install Tracking Code: the code is the \u003ccode\u003edomainCode\u003c/code\u003e value in the snippet. The tag follows Google consent mode: it records only while \u003ccode\u003eanalytics_storage\u003c/code\u003e is granted, and a container without consent mode records as usual. \u003ca href\u003d\"https://monolytics.app/cookie-consent/\"\u003eHow to connect your banner\u003c/a\u003e"
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createArgumentsQueue = require('createArgumentsQueue');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const setInWindow = require('setInWindow');

const TRACKER_URL = 'https://cloud.monolytics.app/tracker.js';
const CONSENT_TYPE = 'analytics_storage';
const domainCode = data.domainCode;

const followConsent = () => {
  addConsentListener(CONSENT_TYPE, (consentType, granted) => {
    callInWindow(
      'monolytics',
      granted ? 'monolytics_enable_tracking' : 'monolytics_disable_tracking',
    );
  });
};

const install = () => {
  const installedCode = copyFromWindow('_monolyticsSettings.domainCode');
  if (installedCode !== undefined && installedCode !== domainCode) {
    data.gtmOnFailure();
    return;
  }
  if (copyFromWindow('monolytics') === undefined) {
    createArgumentsQueue('monolytics', 'monolytics.q');
  }
  const granted = isConsentGranted(CONSENT_TYPE);
  if (installedCode === undefined) {
    const settings = { domainCode: domainCode, installSource: 'gtm' };
    if (!granted) {
      settings.isTrackingEnabled = false;
    }
    if (!setInWindow('_monolyticsSettings', settings, false)) {
      data.gtmOnFailure();
      return;
    }
    if (granted) {
      // Clears an off state the tracker kept for this tab from a withdrawal.
      callInWindow('monolytics', 'monolytics_enable_tracking');
    }
  } else if (!granted) {
    callInWindow('monolytics', 'monolytics_disable_tracking');
  }
  followConsent();
  injectScript(TRACKER_URL, data.gtmOnSuccess, data.gtmOnFailure, TRACKER_URL);
};

if (getType(domainCode) !== 'string' || domainCode.length === 0) {
  data.gtmOnFailure();
} else {
  install();
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "monolytics"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "monolytics.q"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "_monolyticsSettings"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "_monolyticsSettings.domainCode"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cloud.monolytics.app/tracker.js"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Empty domain code fails before touching the page
  code: |-
    runCode({ domainCode: '' });
    assertThat(calls).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Domain code that is not a string fails before touching the page
  code: |-
    runCode({ domainCode: 1234567890 });
    assertThat(calls).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Settings and queue are set before the canonical loader
  code: |-
    runCode({ domainCode: DOMAIN_CODE });
    assertThat(calls).isEqualTo([
      'copyFromWindow _monolyticsSettings.domainCode',
      'copyFromWindow monolytics',
      'createArgumentsQueue monolytics monolytics.q',
      'setInWindow _monolyticsSettings',
      'injectScript ' + TRACKER_URL + ' ' + TRACKER_URL
    ]);
    assertApi('setInWindow').wasCalledWith(
      '_monolyticsSettings',
      { domainCode: DOMAIN_CODE, installSource: 'gtm' },
      false
    );
- name: Success is reported when the loader has loaded
  code: |-
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('gtmOnSuccess').wasNotCalled();
    loaderCallbacks.onSuccess();
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Failure is reported when the loader fails to load
  code: |-
    runCode({ domainCode: DOMAIN_CODE });
    loaderCallbacks.onFailure();
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Repeat firing for the same domain keeps the settings and the cache token
  code: |-
    runCode({ domainCode: DOMAIN_CODE });
    runCode({ domainCode: DOMAIN_CODE });
    assertThat(calls).isEqualTo([
      'copyFromWindow _monolyticsSettings.domainCode',
      'copyFromWindow monolytics',
      'createArgumentsQueue monolytics monolytics.q',
      'setInWindow _monolyticsSettings',
      'injectScript ' + TRACKER_URL + ' ' + TRACKER_URL,
      'copyFromWindow _monolyticsSettings.domainCode',
      'copyFromWindow monolytics',
      'injectScript ' + TRACKER_URL + ' ' + TRACKER_URL
    ]);
- name: Snippet already installed for the same domain is kept
  code: |-
    pageDomainCode = DOMAIN_CODE;
    pageHasSettings = true;
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('setInWindow').wasNotCalled();
    assertApi('injectScript').wasCalled();
- name: Conflicting domain code fails without rebinding the page
  code: |-
    pageDomainCode = 'other-site';
    pageHasSettings = true;
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('createArgumentsQueue').wasNotCalled();
    assertApi('setInWindow').wasNotCalled();
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
- name: Settings without a domain code fail without loading
  code: |-
    pageHasSettings = true;
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
- name: Existing monolytics function is kept
  code: |-
    pageQueue = () => {};
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('createArgumentsQueue').wasNotCalled();
    assertApi('injectScript').wasCalled();
- name: Granted consent starts tracking and clears an earlier withdrawal
  code: |-
    // GTM reads an unset consent type as granted, so this is also the
    // container without consent mode.
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('setInWindow').wasCalledWith(
      '_monolyticsSettings',
      { domainCode: DOMAIN_CODE, installSource: 'gtm' },
      false
    );
    assertApi('callInWindow').wasCalledWith(
      'monolytics',
      'monolytics_enable_tracking'
    );
    assertApi('addConsentListener').wasCalled();
    assertApi('injectScript').wasCalled();
- name: Denied consent loads the tracker with tracking off
  code: |-
    analyticsGranted = false;
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('setInWindow').wasCalledWith(
      '_monolyticsSettings',
      { domainCode: DOMAIN_CODE, installSource: 'gtm', isTrackingEnabled: false },
      false
    );
    assertApi('injectScript').wasCalled();
    assertApi('callInWindow').wasNotCalled();
- name: Consent granted on the page turns tracking on
  code: |-
    analyticsGranted = false;
    runCode({ domainCode: DOMAIN_CODE });
    consentListener('analytics_storage', true);
    assertApi('callInWindow').wasCalledWith(
      'monolytics',
      'monolytics_enable_tracking'
    );
- name: Consent withdrawn on the page turns tracking off
  code: |-
    runCode({ domainCode: DOMAIN_CODE });
    consentListener('analytics_storage', false);
    assertApi('callInWindow').wasCalledWith(
      'monolytics',
      'monolytics_disable_tracking'
    );
- name: Denied consent turns off a snippet the site installed
  code: |-
    pageDomainCode = DOMAIN_CODE;
    pageHasSettings = true;
    analyticsGranted = false;
    runCode({ domainCode: DOMAIN_CODE });
    assertApi('setInWindow').wasNotCalled();
    assertApi('callInWindow').wasCalledWith(
      'monolytics',
      'monolytics_disable_tracking'
    );
setup: |-
  const TRACKER_URL = 'https://cloud.monolytics.app/tracker.js';
  const DOMAIN_CODE = 'a1b2c3d4e5';
  const calls = [];
  let pageDomainCode;
  let pageHasSettings = false;
  let pageQueue;
  let loaderCallbacks;
  let analyticsGranted = true;
  let consentListener;
  mock('isConsentGranted', (consentType) => {
    return consentType === 'analytics_storage' && analyticsGranted;
  });
  mock('addConsentListener', (consentType, listener) => {
    if (consentType === 'analytics_storage') {
      consentListener = listener;
    }
  });
  mock('callInWindow', () => undefined);
  mock('copyFromWindow', (key) => {
    calls.push('copyFromWindow ' + key);
    return key === 'monolytics' ? pageQueue : pageDomainCode;
  });
  mock('createArgumentsQueue', (fnKey, arrayKey) => {
    calls.push('createArgumentsQueue ' + fnKey + ' ' + arrayKey);
    pageQueue = () => {};
    return pageQueue;
  });
  mock('setInWindow', (key, value, overrideExisting) => {
    calls.push('setInWindow ' + key);
    if (pageHasSettings && !overrideExisting) {
      return false;
    }
    pageHasSettings = true;
    pageDomainCode = value.domainCode;
    return true;
  });
  mock('injectScript', (url, onSuccess, onFailure, cacheToken) => {
    calls.push('injectScript ' + url + ' ' + cacheToken);
    loaderCallbacks = { onSuccess: onSuccess, onFailure: onFailure };
  });


___NOTES___

Created on 08/12/2026, 19:52:41


