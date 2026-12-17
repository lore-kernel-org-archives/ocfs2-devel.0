Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472397;
	b=sJh7Ef8mg+L9YAJ3UnZPnuFnEq9A2ASFrDlfX2o2iwJj+W0AlwZib+xZ04Y0839I/+Rd
	 0d6cu1AHQX21GetVxKoGL32bj9ZVs6ZVVuOwTfZxBkXxcCvD/EUs0oJ4xYuNXjet5u9eQ
	 JnXfRHmt+0shSg9Z1Py5ALbyIs57d2tZMc4W9+BFJ5vhi+gNlQAKLpAbOJL1PxHRklwNb
	 vq3k5mIiKy60thg3BTgP03uqX2T7qhqEva9VT2Ur8zpHuCa3yftK/dP0aaXQ7OF9g1Niy
	 XmFjzilar8VtmNwjjV8JMcYIOdNBr0DB/bmqoFd7L9UWjTaSLKkE7cUxbynPre9+wXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qbDcu4KsiI9500mc2j7viRN8uGzHEt1L9ZzCRo82lxE=;
	b=B0g+s7Mpb/GC3kghIFNPDcxKnjY40HXz4rP1RZadQVLE+L7Psob7cpiTksrGv/majyVC
	 0qpJAul+j4dlz5a81eULNrfYXqlaskRfUqp+XSBaecfMp19Zx5oCCsqQGNy3popokVavr
	 msc/ES5MkF+DBOh/vFXB6LUN84tzLAEApfa4jRn2L2Tdmp5wotI4WbQmT1do2KBz4fDVi
	 C9JqFBNPNPDCI6gHpR8BiLbKHJmIBLHbbStEEhixzXk5K9a+XdovfYxtqfdlryrl2t5Nm
	 nM682wuNvfIjvDJ0iynbHnphRe1lv9PcG0kRWp+1PrT/gvRvQd7HmRtsPlHPaFA43pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MmS6Zo6O;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF168606A321
	for <ocfs2-devel@lists.linux.dev>; Thu, 17 Dec 2026 01:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF168606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MmS6Zo6O
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso244395e9.2
        for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 17:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797472395; x=1798077195; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbDcu4KsiI9500mc2j7viRN8uGzHEt1L9ZzCRo82lxE=;
        b=MmS6Zo6OIkERAMeOQ0tf8xJ7069O60oGav6/u/BCRO4yQ3ajoSIJ1DfzZ2nK0nSqbJ
         qTEJ2qBTHmyRDnx6QaRWsdW7ZHlnbparFRHBO5SZoWNs5b5AydvS2YD0WlydaxsEVp+1
         M3s9NtSvJERnpmvy8drNd2qdP8keRQUnc2QWcCBdXh2OAcOIOcnViWznMTKTJ2NxS7kP
         duEfpg2roJ1lkvGIbKSLNOvJYNW5TFSuRbZJRjfNBe0RYvKVpKhSUHNW/GBnKZXf+Ve8
         lNlMByv3PKrRmfxtL4sZG6lAAKecBQK6XbV19//aYUshM66RKvO/C79ZXXnAn7o/bY6Y
         PU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472395; x=1798077195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbDcu4KsiI9500mc2j7viRN8uGzHEt1L9ZzCRo82lxE=;
        b=eRwdTnQtM5JucddYtke7bkCLm6/93DLFeY9X5mnzf1TxcICCTBnwCNkHrpeYHk+tDr
         VLKJ01V5LSEIatbF+wC5A/4pVWsgGhnpnoOxzzW0BNkhfG3ZcpcasDF0+ijdpgylDx1C
         qNjTgEr62RVQYTJODFKBeFUti4O/kck2RqOrARhQ3+eynYdSiNjbudde7CQph9bgdsdo
         nz/Uvie4iOq9OUXil+0KRUa24olT0B3W5UFymZakmE/z817TET5OMAZ7lu1qq9yzi5SP
         35v3LBG4Ovr76bwP1h9TiDJ+Q7uLdMC0nAS4wYPMSNVsvxrUM+XYjoE9Pr74V+GZBsB2
         kSvA==
X-Forwarded-Encrypted: i=1; AL+hErE1SJb2vpPRVzrTERb6l2BViRvpsZpRHztoOroFsXf2zUYwd4NInZ/ctM122OcFew5+CoWGBTXv5pMp5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uExA8XY6RXtT9Z7q/DvpuOYWnu5a6T5ayrh4kc7xpMsgsBp2Ed+
	RoCbtVgT40u0wfF2RI9PgMQgTmiavypmmX1ILJh1By4fEKwnf2khaDTJGaTGocr0JKY=
X-Gm-Gg: AZFdTZfmgkktzxQ3/RK8NaAzw9QE1tzKt1HeA7DFeATg78CT9+NU5VHBPUTqZeAN6NB
	3Z611OoYCIKy5P8df3KXg+LEL6nnAH4iUdQljmN4Y78PzoUKDHU86V6XZxtzI6kJItbv0csurv3
	BmPGnELCpfbbLY4aAga/mJU+eJ4j4riU0rrFZUts5ZWs59igdEcx4XkmgKcRrsh9HZFtM121Kfk
	+bhi1I2/4adHSzmo+f5yejr3yGof7i8vYDERiMB/RfU9FW0CcXdWDPH1f68IFnLde6FftmMKkZO
	1/sBRAhLyAgC4ccOl3jDgyd/FMIzSNbMvZSuaVP+fkclGbvCiePF+ibgwzczoSGpt2FQRvx4jn8
	adqu3Nb4WQ2B3BuBNW68C2d/BTCsq8jquWvWpFCaW1MSRQeXPHqGVJy8YS2vVdG/4pyPSi+p1dt
	XcCPx9kDYrBKshGJKm1lErXyatPGAW5V0Z1BrF6vhmtFHTWyqO2fiLdRY+5ldao6ohFSTswufuZ
	OkANXta+f4zMorvt4Lj7v/IjC7l05P+F69FYxu1bPRxQYUXfPthlkJpIm4NOkdAvQb08JDsld7E
	VOkV73FHfagHQSSSson8fYsWui7Yz4BiQTo1R9PhDeNjUSawcmTtT0zp
X-Received: by 2002:a05:600d:c:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bd9efdc4c2mr2003415e9.0.1797472395293;
        Wed, 16 Dec 2026 17:53:15 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96d777485sm282251a91.1.2026.12.16.17.53.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:53:14 -0800 (PST)
Message-ID: <0dd5d1c9-aadc-499b-a9d5-7e3e241cc0c0@suse.com>
Date: Thu, 17 Dec 2026 09:53:08 +0800
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2: use the on-disk size of an ACL entry
To: Josef Bacik <josef@bacik.io>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Alexander Mikhalitsyn <alex@amutable.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 04:17, Josef Bacik wrote:
> ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
> posix_acl_entry) for the entries in the xattr, but that's the in-memory
> struct.  It only works because both are 8 bytes, and breaks if somebody
> makes kuid_t bigger.
> 
> Use struct ocfs2_acl_entry instead.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Changing sizeof(posix_acl_entry) could break the code.
In theory, ACL maintainers should notify all ACL users when changing the struct.

Acked-by: Heming Zhao <heming.zhao@suse.com>
> ---
>   fs/ocfs2/acl.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/acl.c b/fs/ocfs2/acl.c
> index 801a2f56ad08c..95bae30a3c30b 100644
> --- a/fs/ocfs2/acl.c
> +++ b/fs/ocfs2/acl.c
> @@ -38,10 +38,10 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>   
>   	if (!value)
>   		return NULL;
> -	if (size < sizeof(struct posix_acl_entry))
> +	if (size < sizeof(struct ocfs2_acl_entry))
>   		return ERR_PTR(-EINVAL);
>   
> -	count = size / sizeof(struct posix_acl_entry);
> +	count = size / sizeof(struct ocfs2_acl_entry);
>   
>   	acl = posix_acl_alloc(count, GFP_NOFS);
>   	if (!acl)
> @@ -66,7 +66,7 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>   		default:
>   			break;
>   		}
> -		value += sizeof(struct posix_acl_entry);
> +		value += sizeof(struct ocfs2_acl_entry);
>   
>   	}
>   	return acl;
> @@ -81,7 +81,7 @@ static void *ocfs2_acl_to_xattr(const struct posix_acl *acl, size_t *size)
>   	char *ocfs2_acl;
>   	size_t n;
>   
> -	*size = acl->a_count * sizeof(struct posix_acl_entry);
> +	*size = acl->a_count * sizeof(struct ocfs2_acl_entry);
>   
>   	ocfs2_acl = kmalloc(*size, GFP_NOFS);
>   	if (!ocfs2_acl)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ocfs2-acl-size-1c9b1ed8084c

