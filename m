Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473750;
	b=IgqAUyK/+teistMSCERx/VuiUZrId0iq41N0h1KC7Tl06/PPDEvZcahurjH/Z1YsXzsN
	 9X6/e2igv9wkMTk1vWIr213YGUBANbhdOqRsCykB8BAaVLFK7pD2FgoJNbRCjAV3avgnM
	 ywMRc3NyNWA+udsLUkDPncZgFUvgPzWLhZ57qfmZb1EaWuYYJkSjx1EH1fKMWonA87QRG
	 tPRGffVXUbfGpL6bglDc2OgDLoDdRhS6od8EseweP3AZMfH55BqhV1RmOixqr82SMfQwF
	 jjOGO6pMTCqC4csWIuNEcGRFU5sIiPm3I1zr5axGpcL+dnkL4LtdD2eeIgItU4ECkCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473750;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BIpXBBK+2lYTssrphDb/GtDIeYycSC4Eo3SSfcEzoNg=;
	b=iy2Rj/d5S3nmtFD03b80W/DEMFSDvKkCTw4AmDawzPfhFZLPnBhFSFHTxuUoG1c3LAtu
	 V7J1e6pKP1nM5Ti6INkPXk0VYOmLZ5ph8srmRKQhD5nRjLdh7UAh+soLEqE0WqfXpZJqe
	 nylmuRx/Gvq9PbzKhwhYYlBAeIoG2ix8pkqM40u8Cwbp0y3LxOfYfv7LUyH+/2TD2fCLT
	 CP+vNKH3GIweuMc8xUzifGNguCCsx0NYJgMqybYtKWJmRv1K4n6K4AptX/ZOTRRH2WPTx
	 y+JL6D5REtYkr6hGhTyzLQTiI3e/iu7raB7b0Pmc16ZxjYFE0uxchA7SqwK2+mlm4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WvSw2wMU;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3733E606A320
	for <ocfs2-devel@lists.linux.dev>; Thu, 17 Dec 2026 02:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3733E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WvSw2wMU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797473746; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=BIpXBBK+2lYTssrphDb/GtDIeYycSC4Eo3SSfcEzoNg=;
	b=WvSw2wMUPis0jknk5/yAK5ULohrciQ1tGITbBdonxW0qrTTeEUyYjiwGJT1gWKoNlrxib571RzszWkSrCWZAVMRoEcYcOg7E0Ioo5WbfrRiHrdntgxAqvH23vFGiYBmM3CF14R3gDcEbPXDCi2kYtGI/sBFSkkokO0orW4G5j2s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHa9pJg_1797473745;
Received: from 30.221.145.171(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHa9pJg_1797473745 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 10:15:45 +0800
Message-ID: <128e4ae5-74bf-49a7-883f-c2f871ac901f@linux.alibaba.com>
Date: Thu, 17 Dec 2026 10:15:44 +0800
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
To: Josef Bacik <josef@bacik.io>, Andrew Morton <akpm@linux-foundation.org>,
 Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Alexander Mikhalitsyn <alex@amutable.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 4:17 AM, Josef Bacik wrote:
> ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
> posix_acl_entry) for the entries in the xattr, but that's the in-memory
> struct.  It only works because both are 8 bytes, and breaks if somebody
> makes kuid_t bigger.
> 
> Use struct ocfs2_acl_entry instead.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/acl.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/acl.c b/fs/ocfs2/acl.c
> index 801a2f56ad08c..95bae30a3c30b 100644
> --- a/fs/ocfs2/acl.c
> +++ b/fs/ocfs2/acl.c
> @@ -38,10 +38,10 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>  
>  	if (!value)
>  		return NULL;
> -	if (size < sizeof(struct posix_acl_entry))
> +	if (size < sizeof(struct ocfs2_acl_entry))
>  		return ERR_PTR(-EINVAL);
>  
> -	count = size / sizeof(struct posix_acl_entry);
> +	count = size / sizeof(struct ocfs2_acl_entry);
>  
>  	acl = posix_acl_alloc(count, GFP_NOFS);
>  	if (!acl)
> @@ -66,7 +66,7 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>  		default:
>  			break;
>  		}
> -		value += sizeof(struct posix_acl_entry);
> +		value += sizeof(struct ocfs2_acl_entry);
>  
>  	}
>  	return acl;
> @@ -81,7 +81,7 @@ static void *ocfs2_acl_to_xattr(const struct posix_acl *acl, size_t *size)
>  	char *ocfs2_acl;
>  	size_t n;
>  
> -	*size = acl->a_count * sizeof(struct posix_acl_entry);
> +	*size = acl->a_count * sizeof(struct ocfs2_acl_entry);
>  
>  	ocfs2_acl = kmalloc(*size, GFP_NOFS);
>  	if (!ocfs2_acl)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ocfs2-acl-size-1c9b1ed8084c

