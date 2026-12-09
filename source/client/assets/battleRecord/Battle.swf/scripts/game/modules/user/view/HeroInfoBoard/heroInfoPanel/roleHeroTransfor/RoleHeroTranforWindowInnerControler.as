package game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.SkillInfoADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class RoleHeroTranforWindowInnerControler
   {
      
      public var ui:RoleHeroTransforWindow;
      
      public function RoleHeroTranforWindowInnerControler()
      {
         super();
      }
      
      private function switchToNoneItemState() : void
      {
         this.ui.item1.visible = false;
         this.ui.item2.visible = false;
         this.ui.item1NeedNum.visible = false;
         this.ui.item2NeedNum.visible = false;
         this.ui.needsblockInnerSkin1.width = 405;
         this.ui.needsblockInnerSkin2.visible = false;
         this.ui.needLevelLabel.x = 161;
         this.ui.needLevelValue.x = 239;
         this.ui.needShengWangLabel.x = 161;
         this.ui.needShengWangValue.x = 220;
         this.ui.needMoneyLabel.x = 161;
         this.ui.needMoneyValue.x = 220;
         this.ui.needExpLabel.x = 161;
         this.ui.needExpValue.x = 220;
      }
      
      private function switchToNeedItemState() : void
      {
         this.ui.needsblockInnerSkin1.width = 175;
         this.ui.needsblockInnerSkin2.visible = true;
         this.ui.item1.visible = true;
         this.ui.item2.visible = true;
         this.ui.item1NeedNum.visible = true;
         this.ui.item2NeedNum.visible = true;
         this.ui.needLevelLabel.x = 41;
         this.ui.needLevelValue.x = 119;
         this.ui.needShengWangLabel.x = 41;
         this.ui.needShengWangValue.x = 100;
         this.ui.needMoneyLabel.x = 41;
         this.ui.needMoneyValue.x = 100;
         this.ui.needExpLabel.x = 41;
         this.ui.needExpValue.x = 100;
      }
      
      public function refreshUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:uint = 0;
         var _loc3_:Vector.<SkillInfoADT> = null;
         var _loc4_:Vector.<SlotTemplete> = null;
         if(this.ui)
         {
            this.addListeners();
            _loc1_ = MainData.getInstance().groupData.roleModle.transfer_num;
            this.ui.transforTimeValue.text = _loc1_.toString();
            _loc2_ = uint(MainData.getInstance().groupData.roleModle.htid);
            this.ui.needLevelValue.text = HeroDataUtil.indexNextTranforNeedLevel(_loc1_ + 1,_loc2_).toString();
            this.ui.needExpValue.text = HeroDataUtil.indexNextTranforNeedExp(_loc1_ + 1,_loc2_).toString();
            this.ui.needMoneyValue.text = HeroDataUtil.indexNextTranforNeedMoney(_loc1_ + 1,_loc2_).toString();
            this.ui.needShengWangValue.text = HeroDataUtil.indexNextTranforNeedPrestige(_loc1_ + 1,_loc2_).toString();
            this.ui.newNickNameValue.text = HeroDataUtil.indexNextTranforGetTitle(_loc1_ + 1,_loc2_);
            _loc3_ = HeroDataUtil.indexCurrentTranforGetNewSkills(_loc1_ + 1,_loc2_);
            if(_loc3_ != null && _loc3_.length > 0)
            {
               if(_loc3_.length >= 1 && Boolean(_loc3_[0]))
               {
                  this.ui.skill1.visible = true;
                  this.ui.skill1.tid = _loc3_[0].id;
               }
               else
               {
                  this.ui.skill1.visible = false;
                  this.ui.skill1.reset();
                  this.ui.skill1.removeImage();
               }
               if(_loc3_.length >= 2 && _loc3_[1] != null)
               {
                  this.ui.skill2.visible = true;
                  this.ui.skill2.tid = _loc3_[1].id;
               }
               else
               {
                  this.ui.skill2.visible = false;
                  this.ui.skill2.reset();
                  this.ui.skill2.removeImage();
               }
            }
            else
            {
               this.ui.skill1.visible = false;
               this.ui.skill1.reset();
               this.ui.skill1.removeImage();
               this.ui.skill2.visible = false;
               this.ui.skill2.reset();
               this.ui.skill2.removeImage();
            }
            _loc4_ = HeroDataUtil.indexNextTranforNeedItems(_loc1_ + 1,_loc2_);
            if(_loc4_.length > 0)
            {
               this.switchToNeedItemState();
            }
            else
            {
               this.switchToNoneItemState();
            }
            this.ui.strFrom.text = Math.floor(MainData.getInstance().groupData.roleModle.strength).toString();
            this.ui.agFrom.text = Math.floor(MainData.getInstance().groupData.roleModle.agile).toString();
            this.ui.intelFrom.text = Math.floor(MainData.getInstance().groupData.roleModle.intelligence).toString();
            this.ui.strTo.text = Math.floor(MainData.getInstance().groupData.roleModle.calculator.getStrength(MainData.getInstance().groupData.roleModle.level,0,1)).toString();
            this.ui.agTo.text = Math.floor(MainData.getInstance().groupData.roleModle.calculator.getAgile(MainData.getInstance().groupData.roleModle.level,0,1)).toString();
            this.ui.intelTo.text = Math.floor(MainData.getInstance().groupData.roleModle.calculator.getIntelligence(MainData.getInstance().groupData.roleModle.level,0,1)).toString();
         }
      }
      
      public function dispose() : void
      {
         if(this.ui)
         {
            this.ui = null;
         }
      }
      
      private function addListeners() : void
      {
         if(this.ui)
         {
            this.ui.ok.addEventListener(MouseEvent.CLICK,this.onOkClick);
            this.ui.cancle.addEventListener(MouseEvent.CLICK,this.onCnacleClick);
         }
      }
      
      private function check() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:Vector.<SlotTemplete> = null;
         var _loc7_:int = 0;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         if(this.ui)
         {
            _loc1_ = uint(int(this.ui.needShengWangValue.text));
            _loc2_ = uint(int(this.ui.needMoneyValue.text));
            _loc3_ = uint(int(this.ui.needExpValue.text));
            _loc4_ = MainData.getInstance().groupData.roleModle.transfer_num;
            _loc5_ = MainData.getInstance().groupData.roleModle;
            _loc6_ = HeroDataUtil.indexNextTranforNeedItems(_loc4_ + 1,_loc5_.htid);
            if(_loc5_.level < int(this.ui.needLevelValue.text))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.54"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            if(MainData.getInstance().userData.prestige_num < _loc1_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.55"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            if(MainData.getInstance().userData.belly_num < _loc2_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.56"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            if(MainData.getInstance().userData.experience_num < _loc3_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.57"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            if(Boolean(_loc6_) && _loc6_.length > 0)
            {
               _loc7_ = int(_loc6_.length);
               _loc8_ = false;
               _loc9_ = 0;
               while(_loc9_ < _loc7_)
               {
                  if(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc6_[_loc9_].tempID) < 0)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("hero.58") + "[" + _loc6_[_loc9_] + "]" + Globalization.getString("hero.59") + Globalization.getString("hero.60"),
                        "textFormat":TextFormatLib.greenbig_14px
                     });
                  }
                  _loc9_++;
               }
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO,{
               "tranferNumFrome":MainData.getInstance().groupData.roleModle.transfer_num,
               "prestigeCost":_loc1_,
               "moneyCost":_loc2_,
               "experienceCost":_loc3_
            });
         }
      }
      
      protected function onCnacleClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.ui.close();
      }
      
      protected function onOkClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.check();
         this.ui.close();
      }
   }
}

