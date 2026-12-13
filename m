Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194026;
	b=vw4h3JuhITRBtpp/t3ZeeaxXSQod+LOP9IXmxMOdAm7yhkVm3Ae74W0/yQtekGfrSzut
	 oPfO8RFpjS7IL8Ol4H6pJn3io2Z+j8zG5YqBPgNbKc4IJCNg22NtfGO5X+xJ9u8s+fXpZ
	 w+PnhieL/CZTNsk8cFgWvOFTgeXlF3nN5gmHzdsXFd9JJ7Rbx5K5kh1cfQjVkTXliT5DD
	 EHXXgXP7cHyomPzHegGBqHtgaOBxnhT5sq4rRrBobzxs5ZWbTW9Yrl6ECtfbriToIdSAL
	 yS7ZPcgtRV+NMpX790u5xbfGZUBoFMctU6OYfRTPGi/+zlvSsuoKWPj+bzk2eIcSqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ME+0k3RNRDTKIbu8muZvqQ32BHnlSpyQvXdwfkGgczw=;
	b=TGtBffQEVtb42gKytExAYyP0JvqJYYexxVMWb8/VujjcIyVor1eu8FLvHS33KuSFM8Bd
	 vcIonmiVXp/opwp0k+v+T3q735r9YPuvvHgjvg6KkyfHYbH97DyqDzexZxc75EKM1pPXa
	 bCvi+80kTx+86Ub7Zys/FOr8WwGkmgyok7gmVqCmqqqmAw8YatEEg1vdLhi4mJ+cE6Nbc
	 Y2abi/pmzIXzR/2tSAsAZqphYtNyl9YE6pnaHWvifvyZBM45cBmDjUwxlP7akRxYr0MxK
	 LpKS37jc/X6PALtUL4n5OlfwXiJGTiUXVuO435jacUrKY1CMD/KDnoaFHHRw+qIX5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89622606A32E
	for <ocfs2-devel@lists.linux.dev>; Sun, 13 Dec 2026 20:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89622606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cc89e86e4dso3952364b6e.2
        for <ocfs2-devel@lists.linux.dev>; Sun, 13 Dec 2026 12:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194025; x=1797798825;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ME+0k3RNRDTKIbu8muZvqQ32BHnlSpyQvXdwfkGgczw=;
        b=kOxF5ZN2Axr6CUFaF9QwAVfOG1ZMIxIUoVCVaNzpCWRJ65Ig/zu7knYm8AFO4Imum4
         4etyh1ZL266t8HapaEOCwGVefYvgPXP1C/rsFbVznMggUOfgyJlwNLoCGVfVITdiONt3
         yfW41VF++4m0Dr2kg1zY1ohIrTYJl4M8Zu8eSAGthZzhpRpjEdjdMsj99nIbnhOGbohs
         N89phKH9YH8m0Kjo6phH/Wx023auoP5L3kamuvhoKn/All2G2ugNqnyf2iUj4rN7xGzh
         2aeHHErSShtDwMTrXlmgE/mS0TZkJj7CrabMqLdapSXgD0J9HDXIG34Ibm5kcbpVjJv5
         UWWA==
X-Forwarded-Encrypted: i=1; AL+hErGDyUco1k7ixUPSbK5rvrMKOOMh9r7CASbydZh5CcdD+fofj5kqOcKKaOejy/hdKki5fhI5eW8SP3cB7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9oP5yxeuQ7O68dc0CyBUw+uklgllfm/ggyCWVCZhNfhOr05V8v
	+5olA2pbI5Nxn0d5/n1U3cg2Oe6BebSN07VU3DzuwdgmFrFl9idVMUFVS2SLW5HGE1kWwK7JklM
	fnrvRu2kk8rQBmK7DtV2Jkl+bPjnqha62loT/MfJ+pqfMwuIsJ/EZ+zTCGL0=
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c1ba:b0:572:e8fb:2125 with SMTP id
 5614622812f47-57fe99bc2bamr6066497b6e.20.1797194025723; Sun, 13 Dec 2026
 12:33:45 -0800 (PST)
Date: Sun, 13 Dec 2026 12:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f0129.77af066b.f53e0.01b1.GAE@google.com>
Subject: [syzbot] Monthly ocfs2 report (Dec 2026)
From: syzbot <syzbot+list3a1ae89af8a0fe5ffbd2@syzkaller.appspotmail.com>
To: jlbec@evilplan.org, joseph.qi@linux.alibaba.com, 
	linux-kernel@vger.kernel.org, mark@fasheh.com, ocfs2-devel@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello ocfs2 maintainers/developers,

This is a 31-day syzbot report for the ocfs2 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/ocfs2

During the period, 0 new issues were detected and 1 were fixed.
In total, 16 issues are still open and 63 have already been fixed.
There are also 3 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  435478  Yes   possible deadlock in ocfs2_try_remove_refcount_tree
                   https://syzkaller.appspot.com/bug?extid=1fed2de07d8e11a3ec1b
<2>  50091   Yes   possible deadlock in ocfs2_reserve_suballoc_bits
                   https://syzkaller.appspot.com/bug?extid=5d516fba7bc3c966c9a9
<3>  20088   Yes   possible deadlock in ocfs2_setattr
                   https://syzkaller.appspot.com/bug?extid=d78497256d53041ee229
<4>  9618    No    possible deadlock in ocfs2_xattr_set
                   https://syzkaller.appspot.com/bug?extid=ba9a789bd1f4d21fcefe
<5>  6342    Yes   kernel BUG in ocfs2_write_cluster_by_desc
                   https://syzkaller.appspot.com/bug?extid=18a87160c7d64ba2e2f6
<6>  604     Yes   kernel BUG in ocfs2_reserve_suballoc_bits
                   https://syzkaller.appspot.com/bug?extid=fd05de09d1267725aa95
<7>  481     Yes   kernel BUG in ocfs2_dio_wr_get_block
                   https://syzkaller.appspot.com/bug?extid=f8b081be889b639423bb
<8>  306     Yes   kernel BUG in _ocfs2_free_suballoc_bits
                   https://syzkaller.appspot.com/bug?extid=2d6d9df993967dde8297
<9>  38      No    possible deadlock in ocfs2_xattr_set_handle (2)
                   https://syzkaller.appspot.com/bug?extid=b4732eab3dcd27c32ae6
<10> 74      Yes   kernel BUG in ocfs2_populate_inode
                   https://syzkaller.appspot.com/bug?extid=779d072a1067a8b1a917

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
