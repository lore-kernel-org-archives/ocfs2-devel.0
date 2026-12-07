Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607504;
	b=n15j9EPBP7IFGhrRL8v/PXXHLp8kRI6D9gnG2p3mP+cz2SxpGvrBOX1CN6ZfRPng1QA4
	 xiIwNW+DHNfE6X98FdsRkPC4m6iiidz85US485wS0z2kWvg5R02d6B4H9d44drCwO2nOr
	 WMYqvxPHs1FFGFuYYWPeel9zM72yJUjqSNHYI09k1cRho/PpxvUSLDXs2fZJVe+iLIlrK
	 SEJCUY2xwT+454uNjnrkroxLl86ns632Ap52b3/GSVEMnDWzfR/a702w7ujipNcPh9Go/
	 aW+GY4kCizWf+1iwsdV0H4BkXNkO9s6R4A3R6Jb6OCNJ2fAwzG5/ijCPzwV6QIKLj+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607504;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Cc:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zA0G5VeeK4A3EDz++77Fi9DtmsBxPDeTi0jevPIlrn0=;
	b=yYHa+A4Hoa73hDoQZTJqCszzz7MsmYfy9JqSZcyCVjDozhjUGatkri8g3+ehn/xs5Jks
	 gqt7zX2xSRx0W06PWoFmuycdBkHxP39WoKBtg3l9N9KGSwByhXJ1vfK64/tw5n1lRaVp1
	 GMQY10q6HsF8MBjV61fMQnvbP+KSspyTuuJbC2DyzR3thpZ1JehbWB4FhD4w0MkN3q5vj
	 U7ZZm4n90P2PVD++yfbgJtyL6lHy8+dq/X4bPp5Zf95Lo8Jt+sKdnWWvybn7MV7SIiaac
	 YU4tLtl9dard3Gw/ovI7mtX9+dUsSgOnHHER8Ce79e5Zgzi7DzS3zQfRSztHuXcitcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZT4oVOU9;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BF2606A324
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 01:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BF2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZT4oVOU9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796607492; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=zA0G5VeeK4A3EDz++77Fi9DtmsBxPDeTi0jevPIlrn0=;
	b=ZT4oVOU96W9OvFk2h6tsPPWuLMZnpbuP5CMt6cguU2BCwWn0oyPu2mayG3jDvs14qVyoyIH5GN4+wskcm+0a5GlRJMqOinbkCHojlTiwZRFmyau7VxSZCVLquTVlv7j1JzZ1fp/57/n80lKNKD2wJcAiLo4fkvl0wGsh98lI7m0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XGMintO_1796607491;
Received: from 30.221.146.93(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGMintO_1796607491 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 09:38:11 +0800
Message-ID: <8ede7bdc-7192-497c-b160-8a5108a5e36f@linux.alibaba.com>
Date: Mon, 7 Dec 2026 09:38:10 +0800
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
Subject: =?UTF-8?Q?Re=3A_OCFS2_with_QEMU_io=5Furing_on_Linux_7=2E3+_?=
 =?UTF-8?Q?=E2=80=94_successful_testing_with_DRBD_and_NVMe-oF?=
To: Gilberto Ferreira <gilberto.nunes32@gmail.com>
References: <CAOKSTBsSXM=fxGOnH6hTmZYn5CS4DE40hJwdrrzNxr_pb+UGhQ@mail.gmail.com>
Cc: Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <CAOKSTBsSXM=fxGOnH6hTmZYn5CS4DE40hJwdrrzNxr_pb+UGhQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 1:02 AM, Gilberto Ferreira wrote:
> Hello Nico and OCFS2 developers,
> 
> Following the recent discussions regarding OCFS2, QEMU, io_uring and
> the removal of IOCB_NOWAIT support from the legacy direct I/O
> implementation (commit 38273e7b153d), I would like to share some
> independent test results from my laboratory.
> 
> I have been working with Proxmox VE since 2011 and am currently
> developing a highly available software-defined storage solution called
> KonnStor.
> 
> Previously, in my OCFS2-based virtualization environments, I had to
> change the QEMU asynchronous I/O mode to threads to avoid I/O issues.
> 
> With Linux 7.3+, I have now successfully run virtual machines on OCFS2
> using io_uring, without applying the experimental OCFS2 iomap patches.
> 
> Test environment
> - Two Proxmox VE nodes.
> - Two Debian Forky-based storage nodes.
> - DRBD synchronous replication.
> - Pacemaker and Corosync.
> - Fencing infrastructure.
> - NVMe over Fabrics (NVMe-oF).
> - Shared OCFS2 filesystem.
> - RAW virtual disk images.
> - QEMU asynchronous I/O configured as io_uring.
> - Linux 7.3 series kernel.
> Initial workload test
> 
> A fio workload was executed for 180 seconds using a virtual machine
> backed by a RAW image on OCFS2.
> 
> The results were:
> Metric Result
> Write operations 77,075
> fsync operations 77,074
> Write IOPS 428
> Write bandwidth 1,713 KiB/s
> Average write latency 1.145 ms
> Average fsync latency 1.181 ms
> P99 write latency 3.195 ms
> P99 fsync latency 3.752 ms
> Maximum write latency 99.742 ms
> Maximum fsync latency 34.743 ms
> Reported I/O errors 0The purpose of this workload was to evaluate
> synchronous write behavior and stability rather than maximum storage
> throughput.
> 
> High availability testing
> 
> I also performed an abrupt failure of one of the storage nodes
> (STG200). No issues were observed during this initial test.
> 
> Additional testing is underway, including abrupt shutdown of a Proxmox
> compute node and VM recovery through the Proxmox HA stack.
> 
> Initial observations
> - QEMU io_uring is working with OCFS2 on Linux 7.3+ in my test environment.
> - Switching to threads or native is no longer necessary in the tested
> configuration.
> - The experimental OCFS2 iomap patch series was not required to
> achieve these results.
> - The initial storage failure test was successful.
> - Further testing is needed to validate long-term stability,
> concurrent workloads, fencing and data integrity after repeated
> failures.
> These results appear consistent with Nico's findings regarding the
> legacy direct I/O implementation and IOCB_NOWAIT.
> 
> My storage architecture differs from the previously reported
> TrueNAS/iSCSI/dm-multipath environment, particularly because it uses
> DRBD synchronous replication and NVMe-oF.
> 
> I am also following the ongoing OCFS2 iomap development with great
> interest. Once the implementation becomes available, I intend to
> compare its performance and behavior against the current stable kernel
> under virtualization and storage failover workloads.
> 
> Thank you all for your continued work on OCFS2.
> 
> I would be happy to contribute further testing results, particularly
> involving Proxmox VE, DRBD, NVMe-oF and highly available shared
> storage.
> 

Thanks for your effort on the testing work.
And the initial ocfs2 iomap conversion is now in -mm tree and will be soon
in linux-next. So please test it once available.

Thanks,
Joseph

