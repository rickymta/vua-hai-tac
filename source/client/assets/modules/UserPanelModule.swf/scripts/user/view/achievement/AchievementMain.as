package user.view.achievement
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.xmlParsers.achievement.Achievement;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.achievement.AchievementSubType;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.event.TreeEvent;
   import user.mediator.achievement.AchievementMediator;
   import user.proxy.achievement.AchievementProxy;
   import user.proxy.achievement.ModelAchievementFinish;
   import user.proxy.achievement.ModelParentType;
   import user.proxy.achievement.ModelSubType;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class AchievementMain extends UISprite implements IModulePart
   {
      
      public var ui:AchievementMainUI;
      
      private var N221:int = 221;
      
      private var N222:int = 222;
      
      public var sendCmdCheckBox:CheckBox;
      
      private var isHasHideAchieve:Boolean = false;
      
      public function AchievementMain()
      {
         var _loc1_:CtrlShowAchieve = null;
         super();
         this.isLive = false;
         this.ui = new AchievementMainUI();
         this.ui.y = 8;
         this.ui.x = -2;
         addChild(this.ui);
         this.ui.tree.addEventListener(TreeEvent.TreeGpBtn_Click,this.onTreeGpClickEvent);
         this.ui.tree.addEventListener(TreeEvent.TreeItemNode_Click,this.onTreeItemClick);
         AppFacade.instance.registerMediator(new AchievementMediator(this));
         for each(_loc1_ in this.ui.ctrlShowAchieves)
         {
            _loc1_.btnClose.addEventListener(MouseEvent.CLICK,this.onCloseShowClick);
         }
      }
      
      private function setTaTcInfo(param1:Achievement, param2:ModelAchievementFinish, param3:CtrlAchievementDetail, param4:int) : void
      {
         param3.y = param4 * (param3.height + 5);
         this.setCtrlAchievementDetailContent(param3,param1,true);
         param3.cbShowCover.visible = param3.cbShow.visible = true;
         param3.cbShow.isCheck = param2.isShow;
         param3.cbShowCover.addEventListener(MouseEvent.CLICK,this.onCbShowCoverClick);
         param3.id = param2.id;
         param3.enabled = true;
         param3.cbShowCover.visible = param3.cbShow.visible = false;
      }
      
      private function onTreeItemClick(param1:TreeEvent) : void
      {
         var _loc6_:CtrlAchievementDetail = null;
         var _loc7_:Achievement = null;
         var _loc9_:ModelAchievementFinish = null;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         this.ui.showSubDetail();
         var _loc2_:int = int(param1.data.nodeId);
         var _loc3_:int = int(param1.data.parentId);
         this.removeAllChild(this.ui.ctrlAchievementDetailContainer);
         var _loc4_:AchievementProxy = AppFacade.instance.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
         var _loc5_:ModelSubType = (_loc4_.modelParentTypeMap[_loc3_] as ModelParentType).modelSubTypeMap[_loc2_];
         var _loc8_:int = 0;
         for each(_loc9_ in _loc5_.finishAchieves)
         {
            _loc7_ = AchievementManager.getAchievement(_loc9_.id);
            if(!_loc7_.isHide)
            {
               _loc6_ = new CtrlAchievementDetail();
               this.setTaTcInfo(_loc7_,_loc9_,_loc6_,_loc8_);
               if(_loc7_.isShowDetail)
               {
                  _loc6_.pgsb.visible = false;
                  _loc6_.pbg.visible = false;
                  _loc6_.enabled = false;
                  _loc6_.cbShowCover.visible = _loc6_.cbShow.visible = true;
               }
               else
               {
                  _loc6_.enabled = false;
                  _loc6_.cbShowCover.visible = _loc6_.cbShow.visible = true;
               }
               _loc8_++;
            }
         }
         if(_loc3_ == 6)
         {
            return;
         }
         for each(_loc9_ in _loc5_.startingAchieves)
         {
            _loc7_ = AchievementManager.getAchievement(_loc9_.id);
            if(!_loc7_.isHide)
            {
               _loc6_ = new CtrlAchievementDetail();
               this.setTaTcInfo(_loc7_,_loc9_,_loc6_,_loc8_);
               if(_loc7_.isShowDetail)
               {
                  _loc6_.lblFinishDes.text = _loc9_.va_a_info[0] + "/" + _loc7_.completeMaxValue;
                  _loc6_.pgsb.updateProgressByVal(_loc9_.va_a_info[0],_loc7_.completeMaxValue);
               }
               _loc8_++;
            }
         }
         if(_loc2_ == 103)
         {
            for(_loc11_ in _loc4_.subType105FinishState)
            {
               _loc12_ = int(_loc11_);
               _loc7_ = AchievementManager.getAchievement(_loc12_);
               _loc6_ = new CtrlAchievementDetail();
               _loc6_.y = _loc8_ * (_loc6_.height + 5);
               this.setCtrlAchievementDetailContent(_loc6_,_loc7_,true);
               _loc6_.cbShowCover.visible = _loc6_.cbShow.visible = true;
               _loc6_.cbShowCover.addEventListener(MouseEvent.CLICK,this.onCbShowCoverClick);
               _loc6_.id = _loc12_;
               _loc6_.enabled = true;
               _loc6_.cbShowCover.visible = _loc6_.cbShow.visible = false;
               _loc13_ = uint(_loc4_.subType105FinishState[_loc11_]);
               _loc6_.lblFinishDes.text = _loc13_ + "/" + _loc7_.completeMaxValue;
               _loc6_.pgsb.updateProgressByVal(_loc13_,_loc7_.completeMaxValue);
               _loc8_++;
            }
         }
         for each(_loc10_ in _loc5_.noStartAchieveIds)
         {
            if(_loc2_ == 103)
            {
               if(_loc4_.subType105FinishState[_loc10_])
               {
                  continue;
               }
            }
            _loc7_ = AchievementManager.getAchievement(_loc10_);
            if(!_loc7_.isHide)
            {
               if(!(_loc7_.htid != "" && int(_loc7_.htid) != MainData.getInstance().groupData.roleModle.htid))
               {
                  _loc6_ = new CtrlAchievementDetail();
                  if(this.N221 == int(_loc10_ / 1000))
                  {
                     _loc6_.pgsb.updateProgressByVal(MainData.getInstance().userData.online_accum_time + TimeManager.getInstance().getTime() / 1000 - MainData.getInstance().userData.login_time,_loc7_.completeMaxValue);
                  }
                  else if(this.N222 == int(_loc10_ / 1000))
                  {
                     _loc6_.pgsb.updateProgressByVal(TimeManager.getInstance().getTime() / 1000 - MainData.getInstance().userData.login_time,_loc7_.completeMaxValue);
                  }
                  _loc6_.enabled = true;
                  _loc6_.y = _loc8_ * (_loc6_.height + 5);
                  this.setCtrlAchievementDetailContent(_loc6_,_loc7_,false);
                  _loc6_.cbShowCover.visible = _loc6_.cbShow.visible = false;
                  _loc6_.id = _loc10_;
                  _loc8_++;
               }
            }
         }
         this.ui.scpSub.updateUI();
         this.ui.scpSub.scrollTo(0);
      }
      
      public function show(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_ACHIEVE_GET_ENEMIESDEFEATNUM);
      }
      
      private function onCbShowCoverClick(param1:MouseEvent) : void
      {
         var _loc2_:AchievementProxy = AppFacade.instance.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
         var _loc3_:CheckBox = ((param1.target as Sprite).parent as CtrlAchievementDetail).cbShow as CheckBox;
         this.sendCmdCheckBox = _loc3_;
         if(_loc3_.isCheck)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_DEL_SHOW_ACHIEVEMENTS,{"id":(_loc3_.parent as CtrlAchievementDetail).id});
         }
         else
         {
            if(_loc2_.showAchievementCount >= 8)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("achievement.10")});
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_SET_SHOW_ACHIEVEMENTS,{"id":(_loc3_.parent as CtrlAchievementDetail).id});
         }
      }
      
      private function setCtrlAchievementDetailContent(param1:CtrlAchievementDetail, param2:Achievement, param3:Boolean) : void
      {
         this.ui.ctrlAchievementDetailContainer.addChild(param1);
         param1.cIco.setContent(UrlManager.getAchievementImgUrl(param2.icoUrl),param2.bgColor);
         param1.achievementName = param2.name;
         if(param2.title == -1)
         {
            param1.titleContainer.visible = false;
         }
         else
         {
            param1.titleContainer.visible = true;
            param1.title = TitleManager.getInstance().getTitleNameByID(param2.title).titleName;
         }
         var _loc4_:Boolean = false;
         if(param2.belly.toString() != "0")
         {
            param1.unit.text = Globalization.getString("achievement.11");
            param1.rewardValue = param2.belly;
            _loc4_ = true;
         }
         if(param2.experience.toString() != "0")
         {
            param1.unit.text = Globalization.getString("achievement.12");
            param1.rewardValue = param2.experience;
            _loc4_ = true;
         }
         if(param2.prestige.toString() != "0")
         {
            param1.unit.text = Globalization.getString("achievement.13");
            param1.rewardValue = param2.prestige;
            _loc4_ = true;
         }
         if(param2.gold.toString() != "0")
         {
            param1.unit.text = Globalization.getString("achievement.14");
            param1.rewardValue = param2.gold;
            _loc4_ = true;
         }
         param1.unit.setTextFormat(TextFormatLib.format_0xFFB932_12px);
         if(!_loc4_)
         {
            param1.rewardContainer.visible = false;
         }
         else
         {
            param1.rewardContainer.visible = true;
         }
         if(param2.isShowDetail)
         {
            if(param3)
            {
               param1.pgsb.visible = true;
               param1.pbg.visible = true;
            }
            else
            {
               param1.pgsb.visible = true;
               param1.pbg.visible = true;
            }
         }
         else
         {
            param1.pgsb.visible = false;
            param1.pbg.visible = false;
         }
         param1.score = param2.score.toString();
         param1.description = param2.des;
      }
      
      private function onTreeGpClickEvent(param1:TreeEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.data.nodeId.toString() == "all")
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_SHOW_ACHIEVEMENTS);
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_ACHIEVEMENTS_BY_IDS,{"parentTypeId":6});
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_LATEST_ACHIEVEMENTS);
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_ACHIEVEMENTS_POINTS_BY_TYPE);
            this.ui.showMain();
            this.ui.tree.closeAllGpNode();
         }
         else
         {
            this.ui.paneParentBg.title = param1.data.data.toString();
            this.ui.paneSubBg.title = param1.data.data.toString();
            _loc2_ = int(param1.data.nodeId);
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_ACHIEVEMENTS_BY_IDS,{"parentTypeId":_loc2_});
         }
      }
      
      private function onCloseShowClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlShowAchieve = Button(param1.target).parent as CtrlShowAchieve;
         AppFacade.instance.sendNotification(NoticeConst.CS_DEL_SHOW_ACHIEVEMENTS,{
            "id":_loc2_.achieveId,
            "willRefresh":true
         });
      }
      
      public function setHideMenu(param1:ModelParentType) : void
      {
         var _loc2_:ModelSubType = null;
         if(this.isHasHideAchieve)
         {
            return;
         }
         this.ui.tree.clearGp(param1.id.toString());
         for each(_loc2_ in param1.modelSubTypeMap)
         {
            if(_loc2_.finishAchieves.length > 0)
            {
               this.ui.tree.addToGp(param1.id.toString(),_loc2_.id.toString(),AchievementManager.getAchievementSubTypeById(_loc2_.id).name);
               this.isHasHideAchieve = true;
            }
         }
      }
      
      private function removeAllChild(param1:Sprite) : void
      {
         while(param1.numChildren > 0)
         {
            param1.removeChildAt(param1.numChildren - 1);
         }
      }
      
      public function setSubTypeProgresses(param1:ModelParentType) : void
      {
         var _loc4_:CtrlSubTypeProgress = null;
         var _loc5_:AchievementSubType = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:ModelSubType = null;
         this.ui.showParentDetail();
         this.removeAllChild(this.ui.ctrlSubTypeProcessContainer);
         var _loc2_:Object = param1.modelSubTypeMap;
         var _loc3_:int = 0;
         for each(_loc8_ in _loc2_)
         {
            _loc5_ = AchievementManager.getAchievementSubTypeById(_loc8_.id);
            _loc6_ = _loc8_.getTotalScore();
            _loc4_ = new CtrlSubTypeProgress();
            _loc4_.y = _loc3_ * (_loc4_.height + 10);
            _loc4_.visible = true;
            _loc4_.id = _loc8_.id;
            _loc4_.ico.setData(UrlManager.getAchievementImgUrl(_loc5_.icon));
            _loc4_.progressBar.updateProgressByVal(_loc6_,AchievementManager.getAchievementSubTotalScoreBySubTypeId(_loc8_.id));
            _loc4_.subName = _loc5_.name;
            _loc4_.score = _loc6_;
            _loc7_ += _loc6_;
            this.ui.ctrlSubTypeProcessContainer.addChild(_loc4_);
            _loc3_++;
         }
         this.ui.progressParentTotal.updateProgressByVal(_loc7_,AchievementManager.getTotalScoreByParentTypeId(param1.id));
      }
      
      public function setShowAchievement(param1:Array) : void
      {
         var _loc3_:CtrlShowAchieve = null;
         var _loc4_:Achievement = null;
         var _loc5_:int = 0;
         var _loc2_:uint = param1.length;
         for each(_loc3_ in this.ui.ctrlShowAchieves)
         {
            _loc3_.visible = false;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc3_ = this.ui.ctrlShowAchieves[_loc5_] as CtrlShowAchieve;
            _loc4_ = AchievementManager.getAchievement(param1[_loc5_]);
            _loc3_.cIco.setContent(UrlManager.getAchievementImgUrl(_loc4_.icoUrl),_loc4_.bgColor);
            _loc3_.achievementName = _loc4_.name;
            _loc3_.achieveId = _loc4_.id;
            _loc3_.visible = true;
            _loc5_++;
         }
      }
      
      public function setParentTypeScore(param1:Object) : void
      {
         var _loc2_:CtrlProgress = null;
         var _loc4_:int = 0;
         var _loc3_:uint = this.ui.ctrlProgresses.length;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = this.ui.ctrlProgresses[_loc5_];
            _loc2_.score = param1[_loc2_.id];
            _loc4_ += _loc2_.score;
            if(_loc5_ != 5)
            {
               _loc2_.pgsb.updateProgressByVal(_loc2_.score,AchievementManager.getTotalScoreByParentTypeId(_loc2_.id));
            }
            _loc5_++;
         }
         this.ui.lblTotalScore.text = _loc4_.toString();
      }
      
      public function setRecentlyAchieve(param1:Array) : void
      {
         var _loc2_:CtrlRecentlyAchieve = null;
         var _loc3_:uint = 0;
         var _loc4_:CtrlRecentlyAchieve = null;
         var _loc5_:Achievement = null;
         for each(_loc2_ in CtrlRecentlyAchieve)
         {
            _loc2_.visible = false;
         }
         _loc3_ = 6;
         _loc3_ = param1.length;
         if(param1.length > 6)
         {
            _loc3_ = 6;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = this.ui.ctrlRecentlyAchieves[_loc6_] as CtrlRecentlyAchieve;
            _loc5_ = AchievementManager.getAchievement(param1[_loc6_]);
            _loc4_.cIco.setContent(UrlManager.getAchievementImgUrl(_loc5_.icoUrl),_loc5_.bgColor);
            _loc4_.achievementName = _loc5_.name;
            _loc4_.achieveDescription = _loc5_.des;
            _loc4_.visible = true;
            _loc6_++;
         }
      }
      
      public function close() : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(AchievementMediator.NAME);
      }
   }
}

