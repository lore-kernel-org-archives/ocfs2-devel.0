Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698801;
	b=utsuH7EZqdP670i+UKClu+qSQloOFWZRqV5pbNJiYK8uegBVM3+qhLqc51lAGckLPhuI
	 VO9AQm/1bzyOrxlqboVfsw6TNwAdbvWArr/VCdMEnUpGwt/Jq57IzzOf6okE9iSPDB7mb
	 IemvE1nQbJoxEERgNyYr5sOorfc2n7qdbYpH4u6JahN225GGBA+/MziV6RjAPXOilxsCs
	 3xA0cf9Vch+wDRqR8Vl2egbGJLyFLg2btfIHomFD3mPsuX262lZdufOaU7QI+WDw2lt3s
	 TQ+7g+YVTfnE3U095XmQ5T16vXCJWh0vG/9Ge7Jmuy0qmCIcreNcYY+4WWzUwacSRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=5CfiKsLGVYqNf+TwQKc1eeGFcKZHLWRsTAePxpb/iss=;
	b=tn5cTo0/M3m7gLAB1hGWZaEQowPOWZN5dmApbojKVvH68qqx/wqoX/arLEiNew2wjfVA
	 FFEC44L30I4q+vmfXlyqve3qQcx4DMelPlllKMQJKx+4x8EcLK0YFSkzoYZF517WzTJI/
	 XPdVJp/VrzplWYwxNzJRvcta9QXXZxCQyngoYdgX2hmFY4bFWLAasfK622NYNiV+4VpJM
	 cTcw8oACRWjgJUFnZ/cfOybi3dn973lFNQSbwBnxoXy41YboW1wkwWryaWNhxC6Y+hkB6
	 5bk9ryC83g4M/fuK7UvcVXkkDtIMB6Rt2RSKbnUKN1P8uwBH5W5k/JVsPiHzSIw00Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNMpMLm8;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C04606A330
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 03:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C04606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNMpMLm8
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1780635241.0
        for <ocfs2-devel@lists.linux.dev>; Mon, 07 Dec 2026 19:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698800; x=1797303600; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5CfiKsLGVYqNf+TwQKc1eeGFcKZHLWRsTAePxpb/iss=;
        b=MNMpMLm8pFR6Dhn/s7w8uk+HuzpWWX1iAb0Fy44qU8GmQqnsnT7F1EyMGyY4hEBkxv
         3FhiU7m7lwbLf7I79Y4p+F5gxqS8llvh804i+iTXLJRFOSlK9dwntf39xMbQN8BiNTKI
         rx9gCZejHpqlyrT5EpEHcko71AISPDc6IAxErrDC0GcyVxbB5KGpiC/J6NchoGQNzvBF
         ekQJhvIJrR8+rSbaS17qt9md3dmgzbNcSW89sA3leki4cXGV1WhqHfzxnnuNriMJxLK/
         wb+nQLUrOgZQr3fqgzlrYgMn2PziW6lfngHfuu0eIYk0xCiNYQKs2fiMrPo88FQft1cq
         2nog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698800; x=1797303600;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CfiKsLGVYqNf+TwQKc1eeGFcKZHLWRsTAePxpb/iss=;
        b=0cBsEcZTiM80V0PMHnfQAk557aZit5fRcUszrzp7grZ9WqUdhLlEFia2iA4Nm+rY0B
         cianu4o8PZgc6hq8w38nipEb92f30s72sdsaoQZNIB4+SSeepZ+Qghe/Tw9lIZ6RJcF3
         uscx1BpA32h0fmGTYaRCB80KJD/hw44wad1Jo88YcgmeosbOPD+mqRPu3Fn0xa7WgIs5
         P6RMCFEnPSXSAIEcxanfn6piyeXZKfTv1sMbvSodbTVirU9GarLzHiGc/eAOluCYeOBY
         InjZSAk1vroYrJpnxT8ADalmngtytvH1k27/iF7oTVPRFVWi/H4NsJ8PAtlPDIk3imgr
         zXrg==
X-Forwarded-Encrypted: i=1; AL+hErFHHHZfhCa6kggqOhjHgBXnTgoqEASVGmM8T34dBF0aJ9GFWwFWkhbDYuTE+U7DLG/hHCXwvAPDA5SN8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXonog8DBtTF/Jh6Zv1YBId4sOiVtTXT0WI2AaMAK21kAIjV8+
	5G4GPipiihWji2rpI3Uw3f6c+/9IYDUHMqPgnoYMpu0wUgEw1bdvnOvt
X-Gm-Gg: AZFdTZfuKzzZsiRtKJQy3DHrl3xW5AP1OUZKV9ZnHMXXAgtFVcSZYIIdA3izbHqLNKB
	SFx27CZLuWzipc4+VnwutsH3njcDSb9/X7HAtHZky0OBIE9LnsxV+uu/SqHvE9Q5rPAOQf17mi4
	kyIphP8KOVJwpZApJneK4+XpJ6PY0RCB7vSVGQyS7F4PRbSoz1MraEdaa2Zr/rCf/HmWdKiSi1i
	M5qMBgfpjMIR2jtfqaMeo5/17afthbjoYuIPmvk2sU1lbLaryaFKnUd09L7mCWQ5PlZBXtUP453
	XTbqaswTOcditc3mB6lEMDu0BkSt49DUeTU6Xg5AiY8nyic3YRqovoDQbTt9OI6GZ1XBPPPfHRR
	7ZGy2tOBqYDWG1/7X1PAmeWVuXYEmFux7Nrn0eVXn8eBmp+oEBuusac60Pu1JymbIQl5ntiaLna
	seSXDnPGauSjXbcts1vH67Gft5x9/rKXOqCYDOO2bjsHtKtQXp8oAdoHDEYi1LCC7cW+lFfoMut
	hBDixUlqP5EPNmy12BROQZhcGgUQhaSdbfJnFOy85lHaRvIGAtN6zSHM7MI9BTqs7LcOkWzUqSJ
	RR/rap4pANckUo1NCT0wqwKIxrOIjFbD/fAtbk8ZYxLrqCSmDw3SatL0FQS5nynCHwr+4h9zQr8
	62YgU
X-Received: by 2002:a67:e706:0:b0:7cc:2f04:a078 with SMTP id ada2fe7eead31-7daec8ac7e2mr11298761137.37.1796698799642;
        Mon, 07 Dec 2026 18:59:59 -0800 (PST)
Received: from smtpclient.apple ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96977ecsm6902481137.4.2026.12.07.18.59.57
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:58 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] ocfs2: use kmemdup() for inode block snapshot
From: Felix Huang <akafelixab@gmail.com>
In-Reply-To: <2fb0400e-0b33-4d6c-b117-b8e77574ef59@linux.alibaba.com>
Date: Mon, 7 Dec 2026 21:59:44 -0500
Cc: Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org,
 kernel test robot <lkp@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <366FA8D5-DD5A-4257-B2B6-F31820379D45@gmail.com>
References: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
 <2fb0400e-0b33-4d6c-b117-b8e77574ef59@linux.alibaba.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Thanks for the pointer. I=E2=80=99ll drop my patch.

Felix

> On Dec 7, 2026, at 9:54=E2=80=AFPM, Joseph Qi =
<joseph.qi@linux.alibaba.com> wrote:
>=20
> This has already been addressed in:
> =
https://lore.kernel.org/ocfs2-devel/20261207110417.733837-1-joseph.qi@linu=
x.alibaba.com/T/#u
>=20
> Thanks,
> Joseph
>=20
> On 12/8/26 10:42 AM, Felix Huang via B4 Relay wrote:
>> From: Felix Huang <akafelixab@gmail.com>
>>=20
>> Replace kmalloc() followed by memcpy() with kmemdup() when =
snapshotting
>> the inode block before filecheck repair.  This simplifies the code
>> without changing the allocation flags, copy size, error handling, or
>> snapshot lifetime.
>>=20
>> No functional changes intended.
>>=20
>> Reported-by: kernel test robot <lkp@intel.com>
>> Closes: =
https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.co=
m/
>> Signed-off-by: Felix Huang <akafelixab@gmail.com>
>> ---
>> Cleanup for a Coccinelle warning reported by the kernel test robot
>> against akpm-mm mm-nonmm-unstable (the commit id in the report,
>> 6a1a4080bd91, no longer exists after a rebase).  This patch is based =
on
>> the branch as of d69357a7d8dc.
>>=20
>> Build tested with CONFIG_OCFS2_FS=3Dm and =3Dy.
>> ---
>> fs/ocfs2/inode.c | 3 +--
>> 1 file changed, 1 insertion(+), 2 deletions(-)
>>=20
>> diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
>> index =
bf3b30da86d22638721f8cb9db15be57352e367b..e42e0a06e8840e26916388f6409c6ddc=
5d924175 100644
>> --- a/fs/ocfs2/inode.c
>> +++ b/fs/ocfs2/inode.c
>> @@ -2291,10 +2291,9 @@ static int =
ocfs2_filecheck_repair_inode_block(struct super_block *sb,
>> 	 * taken afterwards would record that stray flip rather than =
what was
>> 	 * read from disk.  A field by field undo would not restore it =
either.
>> 	 */
>> -	orig =3D kmalloc(sb->s_blocksize, GFP_NOFS);
>> +	orig =3D kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
>> 	if (!orig)
>> 		return -OCFS2_FILECHECK_ERR_FAILED;
>> -	memcpy(orig, bh->b_data, sb->s_blocksize);
>>=20
>> 	rc =3D ocfs2_filecheck_validate_inode_block(sb, bh);
>> 	if (!rc)
>>=20
>> ---
>> base-commit: d69357a7d8dcf4c815773d1f8c2f300b5dd19c82
>> change-id: 20261208-ocfs2-kmemdup-01a8ad7942aa
>>=20
>> Best regards,
>=20

