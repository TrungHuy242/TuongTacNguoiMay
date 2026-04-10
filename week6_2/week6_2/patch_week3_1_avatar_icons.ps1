$homePath = 'C:\Users\ADMIN\week3_1\lib\Screens\home.dart'
$detailPath = 'C:\Users\ADMIN\week3_1\lib\Screens\detail.dart'

$homeContent = Get-Content -Path $homePath -Raw
$detailContent = Get-Content -Path $detailPath -Raw

$homeContent = $homeContent.Replace(
@"
import 'detail.dart';
"@,
@"
import 'detail.dart';

IconData _iconForToken(String token) {
  switch (token) {
    case 'A':
      return Icons.face_rounded;
    case 'L':
      return Icons.emoji_emotions_rounded;
    case 'J':
      return Icons.mood_rounded;
    case 'N':
      return Icons.sentiment_satisfied_alt_rounded;
    default:
      return Icons.account_circle_rounded;
  }
}
"@
)

$homeContent = $homeContent.Replace(
@"
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.36,
                fontWeight: FontWeight.w800,
              ),
            ),
"@,
@"
            child: Icon(
              _iconForToken(label),
              color: Colors.white,
              size: size * 0.44,
            ),
"@
)

$homeContent = $homeContent.Replace(
@"
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
"@,
@"
      child: Icon(
        _iconForToken(label),
        color: Colors.white,
        size: 18,
      ),
"@
)

$detailContent = $detailContent.Replace(
@"
import 'package:flutter/material.dart';
"@,
@"
import 'package:flutter/material.dart';

IconData _iconForToken(String token) {
  switch (token) {
    case 'A':
      return Icons.face_rounded;
    case 'L':
      return Icons.emoji_emotions_rounded;
    case 'J':
      return Icons.mood_rounded;
    case 'N':
      return Icons.sentiment_satisfied_alt_rounded;
    default:
      return Icons.account_circle_rounded;
  }
}
"@
)

$detailContent = $detailContent.Replace(
@"
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
"@,
@"
            child: Icon(
              _iconForToken(label),
              color: Colors.white,
              size: 34,
            ),
"@
)

$detailContent = $detailContent.Replace(
@"
                  child: Text(
                    label,
                    style: TextStyle(
                      color: pinColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
"@,
@"
                  child: Icon(
                    _iconForToken(label),
                    color: pinColor,
                    size: 14,
                  ),
"@
)

Set-Content -Path $homePath -Value $homeContent
Set-Content -Path $detailPath -Value $detailContent
