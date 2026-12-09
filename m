Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820793;
	b=l0pGe4GOaDNdbjtGPK4MoAExc2dwIf1XF9DOuEmAQWjU1jknNcuCtno5e7ynrkJmrr40
	 fZg17i6292rHMkNvpvyghigFqa47c+FH6yxR6UDn4c70zs1EdSUUt5i0NS8GTeQ3I27XT
	 CvfRDVBxa7k0cMmBiRpUNw+YmaBlHsQvstsXAxyQpFBQINCPkjezc7cW6bHWaZM8KYVmH
	 Dwh54ArDb7aWmU6oKktUsY/UukNhqaZDFuMv5ln4T/l11ZVMEIuIGsf++jOblAH3hM6um
	 QSkw8emKjYCZH/kOznye7RgSDOxHAuxCi5OifPDkn+ZK3aiHy4lQXby1jV9uBBM5/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820793;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T3BEPg1ZaGAyP3Z7CD0Y0fuVhjlbQ0cl6/QaA/E+Uzs=;
	b=L4E+R39fSX8mN6zui92KboVzjhOM+VrtpMxSTJJqmuuW5o5PwGX1eZ3q8k0JwNVvTqBm
	 TCFqnmyeJ0Q/C/v/UzZ97DZPt6ZrZ3iK2J3pN80rySmBpHN0uw6k7+DaW82U1QtDVtRIK
	 Y+EbKMFhu3RXb3uBjPSy1wE6ZXqt0fUU80fP6aGW/oT0hKQN5Y1pxl8r5MBeFNTKmJYLU
	 ipfL//dDtea1QkS7/gRYY350ubdZ9kmnbvAUMBlCVjy45Pth81MZMM3PlcVtYF6024FQA
	 qlm1wMwkOBEDUm5Mpz8EMnbXERxI+BCYW0iJSXx3h0sj5eepH6TLJNvpfczsea3c6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WGPP+MUr;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64F7606A688
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64F7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WGPP+MUr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820787; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=T3BEPg1ZaGAyP3Z7CD0Y0fuVhjlbQ0cl6/QaA/E+Uzs=;
	b=WGPP+MUrEf4jc2Q75S9rIxv69ifoTcUwVO19FwZidnXf8eyiTenHSk61tEKDn79R8jl/FdWa7NFkqi1gL4yS0QCam3ma4we8wBd+vJnuTow9px6scvGaYU3m834iky0JEBAtS73hUN+z+20aXVMm2jgoNmADEURSxpC2TjbvBRs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R341e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtfe3u_1796820786;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtfe3u_1796820786 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:53:06 +0800
Message-ID: <e0c02e35-7e43-4848-8c0b-70486ab74c05@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:53:06 +0800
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
Subject: Re: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,
Minor comments on patch 04/06/11, see separate replies for each.
Others look fine and I've given my Reviewed-by.

Thanks,
Joseph

On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> Initially had posted the last commit (== v1), but Sashiko review loop
> led to a rabbit hole with AI fun.
> 
> Thanks,
> Siddh
> 
> Siddh Raman Pant (12):
>   ocfs2: reject local xattrs with both an empty name and an empty value
>   ocfs2: reject xattr names that overlap the header or entries
>   ocfs2: reject xattr bucket entries that overlap the header
>   ocfs2: check the layout of cached xattr blocks
>   ocfs2: check the space used by xattr values and value roots
>   ocfs2: validate the extent list in external xattr value roots
>   ocfs2: reject invalid short external xattr values
>   ocfs2: reject misaligned xattr name offsets
>   ocfs2: reject overlapping entries in xattr blocks
>   ocfs2: copy all xattr names and values when converting a block
>   ocfs2: exclude holes from the xattr bucket's name/value length
>   ocfs2: use the bucket accessor when restoring xattr search
> 
>  fs/ocfs2/xattr.c | 255 ++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 195 insertions(+), 60 deletions(-)
> 

