#include <bits/stdc++.h>
using namespace std;

int main()
{

    string s;
    cin >> s;

    int cnt = 0;

    for (char c : s)
    {
        if (c == '4' || c == '7')
            cnt++;
    }

    // Wrong intentionally
    if (cnt == 4)
        cout << "YES\n";
    else
        cout << "NO\n";

    return 0;
}