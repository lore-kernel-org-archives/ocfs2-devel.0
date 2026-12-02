Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176121;
	b=2+s5nbLieC8HJeJwhYiZIpSIzQjZckRD1vj5QSA+Pzbw8evludxqPz18CsVdbTZwTpYs
	 86+aKqVWcAeDH06bEK9oRWr8lY5yewRtfAGLKLhEDSjUVgFlmnTcDKdFdRGC8NQ/oIUVb
	 Ocs2UnDuVhwng5p15t3mzHE+2T0CQkhjWW86l2gW4GTfIQzUAoQPJjuYT9ojsI8QveNOG
	 TIVnbGCx+wzU8soFo9GT+U53m0vXD6VDNOmfVtkroNtAIbCnnrGzN/gqU3l+g5KVVFmQG
	 R5NDhz5LYDBgAEtzJhptw9A+N/wd3db3SJuJKovZmWyrusA1zSpytMYtchxnllniqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aifOf511LofoJT0xJt9FzjsNpyEy7EFoU0n8bLkNZsk=;
	b=QXRvE31S3Plfv97WSjoH04BGa1CrgzvXQtUTwnz6b7+LeMkw+3ROiKC84J2sz9VId0y6
	 QW9BbsTWW665V3s09WsndOEGlyX2HuNQaJ81vePD1pDbRs3bp1oc9kv4SOW+dKbyCyqyx
	 XT9T9b6pdeyGBk6PHIMqAR4QwW6LTVHLSnPhVI1LvEagkvusIBpOfHf1LettnBL2Myd58
	 4jaP31CRmuMwqtDxHoxLVpjy8n1A4AMPKgYm4da70g7RAAuQTm2N30mRNTJfCRVyQ+vpf
	 X/8CZKF4dgR3Po6HqHdUeyj/0yd1zksKPyk2J5OO7DztjRtblW5xaZzjEWfvHO+T3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p4AP/14J";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2B1606A31A
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 01:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A2B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4AP/14J
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b563e5cbc3so2105237c88.0
        for <ocfs2-devel@lists.linux.dev>; Tue, 01 Dec 2026 17:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176120; x=1796780920; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aifOf511LofoJT0xJt9FzjsNpyEy7EFoU0n8bLkNZsk=;
        b=p4AP/14JwYm88un3hicp3K5WtcHubFuYhlWjEVQIN6ClymotprNB2mDO2sciQIX/hv
         YyHj1zgdfwGYRna67c57UgH7FwI1DY5hI+ADlI9w3xEo0U3Go4uW8nm4Cm6d/1y8aMJ4
         fA7mAkv3pastzACs2kQhlkFDLX3a2rMyqBxFUfKDvbaflNAh9Pr80jVDYzKCoEQinw91
         +IGKE2d75MTlwaR+VkVi2Pdzw4KM7WvMj49DdWyXKVH+/kKVj125QzBVj5MzFmVsG92N
         qG8WWkkZR2j8vjXAKZKMNG1IVHiYn2TKOmmatu5QVkz7phjEPDuYgsojiR9HrqbCnoAo
         3JIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176120; x=1796780920;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aifOf511LofoJT0xJt9FzjsNpyEy7EFoU0n8bLkNZsk=;
        b=fuyGvFjNlj/YyHlEozhCq74WGT36CSyPVL1t1Es5j0JgaiGZGFCb1ihiObeHVO7Jaf
         Ndj7lNkFDN+P5t5x2sZwQErmA8FrOsv5DxvScGQ3j5MkKWIhVeTBoaC43WdLCcZJucau
         LXV1rNktdCk9YdD3AZHTVxEbW81OmKGiSxPDzfuLtF5n60clGPtpLH+cAg39WYq7a7ZX
         QsROmFQStYAKWtxTkOSipuWic2A9wOv6+t1vTGO/treYQxtmMIf5vkhp53IZXxQ0Vtks
         wRnZXE9FCBvPwdxjQMB0ZUTmBCKU0lPUzZCQ09OdIjW8IygGPCJ+QVKhNtX3ZtNkklic
         Y5YQ==
X-Gm-Message-State: APuU4Z9jVXZ0lPy16Hmf7Disey3+EWcBxUR2kuAPsiDOpbWFGVaKI8dQ
	C09hTgK09VvuWXhH5CRVCxwbuV6S0avAz0UkUkUgNfK2Y761yqr6jPirhdn0Nw==
X-Gm-Gg: AZFdTZenkNtke4O48kPH4Cy2q0ld+lkfZsJ0FXhM/JQn/zwE/VwbdkQVfzt1YqOj5g1
	iqoZJQvsnwQwthDGbknVb4taYMgxp28EWva2zDTOWsHDRYRhJZH9EygAREwugBrvdvR92DuuzfH
	kumWMEDpYVmfYu6bkG5n+Ul4/7WyG/8wZH8gj6Abd72EggJyVLmTB4pfcqN+uqR43TIXmdHcldT
	rBd7MqCLmONOZmTj2kU8lXy3DXzaDNlAuZGIyM7Y3slI3bVfPOioOcjcrP42g0xA87u03Bk7x1P
	UV59E/4c5ovSfWzTZaPZC91eAEJSSBySgWTZIUA9MIVMtqphg8UUrKf8U+jW7jxUMHzZkNPvb5d
	WNp4YS3sUjf0gOxlNvUPZVe9D8ddnJHMacaH2AsC3Lqv8Hs72BUePReQC92DWEExUr/z6X0hB+A
	iSjoJ4bl6Qch++NpD/MUaH2wwAcN6dMOpzcNhfuAxkvSNJegse1mNrI3bfMjS96tnzlMt2gCCnu
	OJxujgUiZHu1D8nPUA9sFUQOI4WUq7a0eNObvm9Ka5AqVvngefOptwQaV/tsC2JhvDNxv2CUeS5
	5H5HT6gTE2WgSIQ4V935GZLH4VwdKW77pcNskHfKA6gp
X-Received: by 2002:a05:7022:e80a:b0:1b3:a8ee:a0e5 with SMTP id a92af1059eb24-1b5567e6419mr39113944c88.2.1796176119949;
        Tue, 01 Dec 2026 17:48:39 -0800 (PST)
Received: from [30.180.33.101] ([192.254.85.125])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm80866966c88.11.2026.12.01.17.48.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:48:39 -0800 (PST)
Message-ID: <c2b913c0-3f2d-4a55-8b2a-b7b697c27f6e@gmail.com>
Date: Wed, 2 Dec 2026 09:48:36 +0800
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
Subject: Re: Testing OCFS2 on Proxmox VE kernels, and a question about
 AI-assisted fixes
To: Nico Schmidt <nico.schmidt@pegaprox.com>,
 "joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>,
 "heming.zhao@suse.com" <heming.zhao@suse.com>
Cc: "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>,
 Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>
References: <vwp3iwzYSFQ8ulDn5er-MQPln54U5gIfALVWz_C0a9iGXz4izKgIcMM9m7NoxeJZQBlZMO_JoEcnoh0lakiAFiO5FR3pczbdavl237cxjf4=@pegaprox.com>
From: Joseph Qi <jiangqi903@gmail.com>
In-Reply-To: <vwp3iwzYSFQ8ulDn5er-MQPln54U5gIfALVWz_C0a9iGXz4izKgIcMM9m7NoxeJZQBlZMO_JoEcnoh0lakiAFiO5FR3pczbdavl237cxjf4=@pegaprox.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/2/26 2:01 AM, Nico Schmidt wrote:
> Hi Joseph, hi Heming,
> 
> I'm Nico from PegaProx, an open-source (AGPL) management tool for Proxmox VE clusters.
> We are building shared datastores for PVE on OCFS2: o2cb with global heartbeat on the data LUNs, iSCSI and FC SANs with multipath, qcow2 images and reflink. 
> For people who leave VMFS but keep their SANs, it is the closest thing PVE has.
> 
> Since we depend on OCFS2, we would like to help:
> 
> - run our checks on every new Proxmox VE kernel and report regressions here, with a reproducer
> - test patches on real multipath SAN setups and send Tested-by
> - fix open syzbot reports in the code we rely on (trim, refcount/reflink, the allocator)
> 
> Before we send any code, a question. We develop with AI coding tools. 
> Every patch would be reviewed by one of us, carry one of our Signed-off-by, and state in the changelog which tool was used and for what, as Documentation/process/generated-content.rst asks. 
> Each fix would be tested before it reaches you: the syzbot reproducer, a kernel with KASAN and lockdep, fstests, and a three-node lab with a real SAN, multipath, node crashes and path loss.
> 
> Would you take patches made this way? 

Yes, I'm happy that you send fix once you've found any issue.
And now ocfs2-devel is included in sashiko, so please also check sashiko
review comments as well.

Thanks,
Joseph

> If not, that is fine, and we stay with testing and reports.
> 
> One thing we already see: on the 7.0-based PVE kernels, O_DIRECT writes through io_uring that grow a qcow2 image fail with EIO when OCFS2 runs in cluster mode on a dm-multipath device:
> 
>   ocfs2_dio_end_io:2419 ERROR: Direct IO failed, bytes = -5
> 
> aio=native and aio=threads work, local mode works, o2cb without multipath works, and ext4 and xfs on the same multipath device work.
> It looks like the write half of Proxmox bug 5430, open since 2024. I will send a separate report with a qemu-io reproducer once we have confirmed it on a mainline kernel.
> 

