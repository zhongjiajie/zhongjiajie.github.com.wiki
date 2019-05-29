# 我们的工作流程

$(other_branch) 
$(other_branch) git checkout master
$(master) git pull

$(master) git chekcout -b new_feature master
$(new_feature)

# 这里是一段比较长的时间

$(new_feature) git add <file1> <file2> <file3>
$(new_feature) git commit -m 'commit message'

# 要确保work space 和 index/stage 区干净

# fetch的是本地的 origin分支
$(new_feature) git fetch origin master
$(new_feature) git rebase origin/master

$(new_feature) git checkout master
$(master) git merge --ff-only new_feature

$(master)  git branch -D new_feature