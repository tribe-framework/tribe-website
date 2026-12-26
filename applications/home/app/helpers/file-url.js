import ENV from 'home/config/environment';

export default function fileUrl(file) {
  const url = typeof file === 'string' ? file : file?.url;

  if (typeof url !== 'string' || url === '') {
    return '';
  }

  const apiUrl = (ENV.TribeENV.API_URL ?? '').replace(/\/+$/, '');

  if (apiUrl === '' || url.startsWith(apiUrl) || /^https?:\/\//i.test(url)) {
    return url;
  }

  return apiUrl + '/' + url.replace(/^\/+/, '');
}
