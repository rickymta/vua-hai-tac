package game.modules.user.mediator
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.TimerCallBackBehavior;
   import game.behavior.effects.GlowEndCallBackBehavior;
   import game.data.MainData;
   import game.data.copy.HeroCopyInfo;
   import game.data.formation.FormationData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDetailDataForWatch;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.model.AutoLoadSwfAnimationADT;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import game.modules.user.model.SoulTransferProxy;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.modules.user.view.soulTransfer.HeroSoulTransferPropertyToolTip;
   import game.modules.user.view.soulTransfer.HeroSoulTransferSuccWindow;
   import game.modules.user.view.soulTransfer.WindowOfHeroSoulTransfer;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.customTooltip.SingleTextToolTipContent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.HTMLForTextField;
   
   public class HeroSoulTransferWindowMediator extends Mediator
   {
      
      public static const NAME:String = "HeroSoulTransferWindowMediator";
      
      private var data:HeroSoulTransferConfigData;
      
      private const FIX:int = 4;
      
      public function HeroSoulTransferWindowMediator()
      {
         super(NAME);
      }
      
      public function refreshWindow(param1:HeroSoulTransferConfigData) : void
      {
         var window:WindowOfHeroSoulTransfer;
         var model:HeroDetailData = null;
         var rebirth:uint = 0;
         var from:HeroDetailDataForWatch = null;
         var BASE:int = 0;
         var fromxml:XML = null;
         var fromvalueOfAtt:Number = NaN;
         var fromvalueOfAttDef:Number = NaN;
         var fromvalueOfKill:Number = NaN;
         var fromvalueOfKillDef:Number = NaN;
         var fromvalueOfMgi:Number = NaN;
         var fromvalueOfMgiDef:Number = NaN;
         var after:HeroDetailDataForWatch = null;
         var afterxml:XML = null;
         var aftervalueOfAtt:Number = NaN;
         var aftervalueOfAttDef:Number = NaN;
         var aftervalueOfKill:Number = NaN;
         var aftervalueOfKillDef:Number = NaN;
         var aftervalueOfMgi:Number = NaN;
         var aftervalueOfMgiDef:Number = NaN;
         var stringFromOfAtt:String = null;
         var stringFromOfAttDef:String = null;
         var stringFromOfKill:String = null;
         var stringFromOfKillDef:String = null;
         var stringFromOfMgi:String = null;
         var stringFromOfMgiDef:String = null;
         var stringAfterOfAtt:String = null;
         var stringAfterOfAttDef:String = null;
         var stringAfterOfKill:String = null;
         var stringAfterOfKillDef:String = null;
         var stringAfterOfMgi:String = null;
         var stringAfterOfMgiDef:String = null;
         var fnameColor:uint = 0;
         var anameColor:uint = 0;
         var data:HeroSoulTransferConfigData = param1;
         if(PopUpCenter.containsWin(WindowOfHeroSoulTransfer.NAME))
         {
            PopUpCenter.removePopUp(WindowOfHeroSoulTransfer.NAME);
         }
         window = new WindowOfHeroSoulTransfer();
         PopUpCenter.addPopUp(WindowOfHeroSoulTransfer.NAME,window,true,true);
         this.setViewComponent(window);
         this.data = data;
         if(Boolean(data) && Boolean(this.ui))
         {
            model = MainData.getInstance().groupData.indexHeroByHtid(data.needHeroTid);
            rebirth = model ? uint(model.rebirthNum) : 0;
            from = new HeroDetailDataForWatch({
               "hid":data.needHeroTid,
               "htid":data.needHeroTid,
               "rebirthNum":0
            });
            BASE = 10000;
            fromxml = XmlManager.heroTemplete.elements().(@htid == data.needHeroTid)[0];
            fromvalueOfAtt = int(fromxml.@phyFDmgRatio) / BASE;
            fromvalueOfAttDef = fromxml.@phyFEptRatio / BASE;
            fromvalueOfKill = fromxml.@killFDmgRatio / BASE;
            fromvalueOfKillDef = fromxml.@killFEptRatio / BASE;
            fromvalueOfMgi = fromxml.@mgcFDmgRatio / BASE;
            fromvalueOfMgiDef = fromxml.@mgcFEptRatio / BASE;
            after = new HeroDetailDataForWatch({
               "hid":data.afterTransferTid,
               "htid":data.afterTransferTid,
               "rebirthNum":0
            });
            afterxml = XmlManager.heroTemplete.elements().(@htid == data.afterTransferTid)[0];
            aftervalueOfAtt = int(afterxml.@phyFDmgRatio) / BASE;
            aftervalueOfAttDef = afterxml.@phyFEptRatio / BASE;
            aftervalueOfKill = afterxml.@killFDmgRatio / BASE;
            aftervalueOfKillDef = afterxml.@killFEptRatio / BASE;
            aftervalueOfMgi = afterxml.@mgcFDmgRatio / BASE;
            aftervalueOfMgiDef = afterxml.@mgcFEptRatio / BASE;
            stringFromOfAtt = HeroDataUtil.getHeroAttGiftLevelString(fromvalueOfAtt);
            stringFromOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(fromvalueOfAttDef);
            stringFromOfKill = HeroDataUtil.getHeroAttGiftLevelString(fromvalueOfKill);
            stringFromOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(fromvalueOfKillDef);
            stringFromOfMgi = HeroDataUtil.getHeroAttGiftLevelString(fromvalueOfMgi);
            stringFromOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(fromvalueOfMgiDef);
            stringAfterOfAtt = HeroDataUtil.getHeroAttGiftLevelString(aftervalueOfAtt);
            stringAfterOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(aftervalueOfAttDef);
            stringAfterOfKill = HeroDataUtil.getHeroAttGiftLevelString(aftervalueOfKill);
            stringAfterOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(aftervalueOfKillDef);
            stringAfterOfMgi = HeroDataUtil.getHeroAttGiftLevelString(aftervalueOfMgi);
            stringAfterOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(aftervalueOfMgiDef);
            this.ui.line12.text = from.baseStrength.toString();
            if(after.baseStrength > from.baseStrength)
            {
               this.ui.line14.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
               this.ui.line14.text = after.baseStrength.toString();
            }
            else
            {
               this.ui.line14.defaultTextFormat = TextFormatLib.format_0xb9975b_12;
               this.ui.line14.text = after.baseStrength.toString();
            }
            this.ui.line22.text = from.baseAgile.toString();
            if(after.baseAgile > from.baseAgile)
            {
               this.ui.line24.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
               this.ui.line24.text = after.baseAgile.toString();
            }
            else
            {
               this.ui.line24.defaultTextFormat = TextFormatLib.format_0xb9975b_12;
               this.ui.line24.text = after.baseAgile.toString();
            }
            this.ui.line32.text = from.baseIntelligence.toString();
            if(after.baseIntelligence > from.baseIntelligence)
            {
               this.ui.line34.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
               this.ui.line34.text = after.baseIntelligence.toString();
            }
            else
            {
               this.ui.line34.defaultTextFormat = TextFormatLib.format_0xb9975b_12;
               this.ui.line34.text = after.baseIntelligence.toString();
            }
            this.ui.line42.value = NumberHelper.getNumberString(fromvalueOfAtt,this.FIX);
            this.ui.line46.value = NumberHelper.getNumberString(aftervalueOfAtt,this.FIX);
            this.ui.line42.text = stringFromOfAtt;
            this.ui.line46.text = stringAfterOfAtt;
            this.ui.line44.value = NumberHelper.getNumberString(fromvalueOfAttDef,this.FIX);
            this.ui.line48.value = NumberHelper.getNumberString(aftervalueOfAttDef,this.FIX);
            this.ui.line44.text = stringFromOfAttDef;
            this.ui.line48.text = stringAfterOfAttDef;
            this.ui.line52.value = NumberHelper.getNumberString(fromvalueOfKill,this.FIX);
            this.ui.line56.value = NumberHelper.getNumberString(aftervalueOfKill,this.FIX);
            this.ui.line52.text = stringFromOfKill;
            this.ui.line56.text = stringAfterOfKill;
            this.ui.line54.value = NumberHelper.getNumberString(fromvalueOfKillDef,this.FIX);
            this.ui.line58.value = NumberHelper.getNumberString(aftervalueOfKillDef,this.FIX);
            this.ui.line54.text = stringFromOfKillDef;
            this.ui.line58.text = stringAfterOfKillDef;
            this.ui.line62.value = NumberHelper.getNumberString(fromvalueOfMgi,this.FIX);
            this.ui.line66.value = NumberHelper.getNumberString(aftervalueOfMgi,this.FIX);
            this.ui.line62.text = stringFromOfMgi;
            this.ui.line66.text = stringAfterOfMgi;
            this.ui.line64.value = NumberHelper.getNumberString(fromvalueOfMgiDef,this.FIX);
            this.ui.line68.value = NumberHelper.getNumberString(aftervalueOfMgiDef,this.FIX);
            this.ui.line64.text = stringFromOfMgiDef;
            this.ui.line68.text = stringAfterOfMgiDef;
            this.ui.preTransferName.text = from.name;
            fnameColor = HeroDataUtil.indexHeroNameColor(from.htid);
            anameColor = HeroDataUtil.indexHeroNameColor(after.htid);
            if(fnameColor == 16777215)
            {
               this.ui.preTransferName.text = from.name;
            }
            else
            {
               this.ui.preTransferName.htmlText = HTMLForTextField.getFontTag(from.name,fnameColor,12,"Verdana");
            }
            this.ui.preTransferName.x = this.ui.preStand.x + 40 - this.ui.preTransferName.transform.pixelBounds.width / 2;
            if(anameColor == 16777215)
            {
               this.ui.afterTransferName.text = after.name;
            }
            else
            {
               this.ui.afterTransferName.htmlText = HTMLForTextField.getFontTag(after.name,anameColor,12,"Verdana");
            }
            this.ui.soulTipArea.tooltipClass = SingleTextToolTipContent;
            this.ui.priciouseTipArea.tooltipClass = SingleTextToolTipContent;
            this.ui.afterTransferName.x = this.ui.afterStand.x + 40 - this.ui.afterTransferName.transform.pixelBounds.width / 2;
            this.ui.needSoul.text = data.costSoul.toString();
            this.ui.needpreciouse.text = data.needHeroPreciouseLevel.toString();
            this.ui.priciouseTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_47,data.needHeroPreciouseLevel);
            this.ui.preKillSkillTipArea.tooltipClass = skillTooltip;
            this.ui.preSimpleSkillTipArea.tooltipClass = skillTooltip;
            this.ui.afterKillSkillTipArea.tooltipClass = skillTooltip;
            this.ui.afterSimpleSkillTipArea.tooltipClass = skillTooltip;
            this.ui.preSimpleSkillTipArea.showString = from.skillInfo.nomalSkill;
            this.ui.preKillSkillTipArea.showString = from.skillInfo.killSkill;
            this.ui.afterSimpleSkillTipArea.showString = after.skillInfo.nomalSkill;
            this.ui.afterKillSkillTipArea.showString = after.skillInfo.killSkill;
            this.ui.preNormalSkillNameValue.text = from.skillInfo.nomalSkill.name;
            this.ui.afterNormalSkillNameValue.text = after.skillInfo.nomalSkill.name;
            this.ui.preKillSkillNameValue.text = from.skillInfo.killSkill.name;
            this.ui.afterKillSkillNameValue.text = after.skillInfo.killSkill.name;
            this.ui.preSimpleSkillTipArea.showString = from.skillInfo.nomalSkill;
            this.ui.preKillSkillTipArea.showString = from.skillInfo.killSkill;
            if(data.soulType == HeroSoulTransferConfigData.SOUL_ICON_TYPE_BLUE)
            {
               this.ui.soulIcon.bitmapData = UIManager.getUISkin("hero_soul_blue_icon").bitmapData;
               this.ui.line7_soulIcon.bitmapData = UIManager.getUISkin("hero_soul_blue_icon").bitmapData;
               this.ui.soulTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_44,data.costSoul);
            }
            else
            {
               this.ui.soulIcon.bitmapData = UIManager.getUISkin("hero_soul_icon").bitmapData;
               this.ui.line7_soulIcon.bitmapData = UIManager.getUISkin("hero_soul_icon").bitmapData;
               this.ui.soulTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_45,data.costSoul);
            }
            this.ui.line7_costBely.text = data.needHeroLevel.toString();
            this.ui.line7_costYueLi.text = data.costYueLi.toString();
            this.ui.line7_needRebirth.text = data.needHeroRebirth.toString();
            this.ui.line7_needSoul.text = data.costSoul.toString();
            this.ui.preStand.tooltipClass = HeroSoulTransferPropertyToolTip;
            this.ui.preStand.refresh(data.needHeroTid);
            this.ui.afterStand.tooltipClass = HeroSoulTransferPropertyToolTip;
            this.ui.afterStand.refresh(data.afterTransferTid);
            if(data.transfered)
            {
               this.ui.ok.enabled = false;
               this.ui.ok.text = HeroSoulTansferStringConst.soulTransfer_43;
            }
            else
            {
               this.ui.ok.enabled = true;
               this.ui.ok.setToolTip(HeroSoulTansferStringConst.soulTransfer_48);
               this.ui.ok.text = HeroSoulTansferStringConst.soulTransfer_18;
               this.ui.ok.addEventListener(MouseEvent.CLICK,this.onOkClick);
            }
         }
      }
      
      protected function onOkClick(param1:MouseEvent) : void
      {
         var _loc8_:String = null;
         var _loc9_:HeroSoulTransferConfigData = null;
         param1.stopImmediatePropagation();
         var _loc2_:SoulTransferProxy = AppFacade.instance.retrieveProxy(SoulTransferProxy.NAME) as SoulTransferProxy;
         var _loc3_:HeroDetailData = _loc2_.indexHeroDataByHtid(this.data.needHeroTid);
         var _loc4_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
         var _loc5_:HeroCopyInfo = MainData.getInstance().heroCopyData.getCopyInfoByCopyID(this.data.needPastCopyid);
         _loc2_.regetAllHero();
         _loc2_.iniAllHeroRecriutData();
         if(this.data.preNeedHeroid > 0)
         {
            _loc9_ = _loc2_.indexHeroSoulTransferConfigData(this.data.preNeedHeroid);
            if(!_loc9_.transfered)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_28,HeroDataUtil.indexHeroNameBytid(this.data.preNeedHeroid)),
                  "textFormat":TextFormatLib.greenBig_14px
               });
               return;
            }
         }
         if(!this.data.recritedHero || _loc3_ == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_27,HeroDataUtil.indexHeroNameBytid(this.data.needHeroTid)),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(this.data.preNeedHeroid > 0 && _loc5_ == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_30,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(Boolean(this.data.needPastCopyid > 0) && Boolean(_loc5_) && !MainData.getInstance().heroCopyData.copyIsPassed(this.data.needPastCopyid))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_30,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(MainData.getInstance().tavernData.hasHero(_loc3_.htid))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_27,HeroDataUtil.indexHeroNameBytid(this.data.needHeroTid)),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(_loc4_.hasHeroByID(_loc3_.hid))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_35,HeroDataUtil.indexHeroNameBytid(this.data.needHeroTid)),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(this.data.transfered)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_26,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(_loc3_.rebirthNum < this.data.needHeroRebirth)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_29,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(_loc3_.level < this.data.needHeroLevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_37,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         var _loc6_:uint = this.data.costSoul;
         var _loc7_:uint = 0;
         if(this.data.soulType == HeroSoulTransferConfigData.SOUL_ICON_TYPE_VIOLET)
         {
            _loc7_ = uint(MainData.getInstance().userData._purpleSoul);
            _loc8_ = HeroSoulTansferStringConst.soulTransfer_52;
         }
         else
         {
            _loc7_ = uint(MainData.getInstance().userData._blueSoul);
            _loc8_ = HeroSoulTansferStringConst.soulTransfer_51;
         }
         if(_loc6_ > _loc7_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_32,_loc8_),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(_loc3_.preciousLevel < this.data.needHeroPreciouseLevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_33,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(MainData.getInstance().userData.experience_num < this.data.costYueLi)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroSoulTansferStringConst.soulTransfer_34,
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(Boolean(_loc3_) && Boolean(_loc2_))
         {
            _loc2_.sendSoulTransferToServer(_loc3_.hid,this.data.afterTransferTid,this.data.needHeroTid);
         }
      }
      
      private function getPropertyHtml(param1:String, param2:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16774606,13,"Verdana") + HTMLForTextField.getFontTag(param2,65280,13,"Verdana");
      }
      
      private function getNormal(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16774606,13,"Verdana");
      }
      
      private function getBigString(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,65280,13,"Verdana");
      }
      
      private function shine() : void
      {
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.preStand);
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.afterStand);
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.line_uiskin_01);
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.line_uiskin_02);
         BehaviorManager.getInstance().addBehaviorAt(GlowEndCallBackBehavior,this.ui.preStand,{
            "duration":0.3,
            "strength":1.5,
            "color":9561600,
            "totalTime":2,
            "endCallback":this.onAnimationEnd
         });
         BehaviorManager.getInstance().addBehaviorAt(GlowEndCallBackBehavior,this.ui.afterStand,{
            "duration":0.3,
            "strength":1.5,
            "color":9561600,
            "totalTime":2
         });
         BehaviorManager.getInstance().addBehaviorAt(GlowEndCallBackBehavior,this.ui.line_uiskin_01,{
            "duration":0.3,
            "strength":1.5,
            "color":9561600,
            "totalTime":2
         });
         BehaviorManager.getInstance().addBehaviorAt(GlowEndCallBackBehavior,this.ui.line_uiskin_02,{
            "duration":0.3,
            "strength":1.5,
            "color":9561600,
            "totalTime":2
         });
      }
      
      private function onAnimationEnd() : void
      {
         var win:HeroSoulTransferSuccWindow;
         var adt0:AutoLoadSwfAnimationADT;
         this.ui.close();
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.preStand);
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.afterStand);
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.line_uiskin_01);
         BehaviorManager.getInstance().removeBehavior(GlowEndCallBackBehavior,this.ui.line_uiskin_02);
         win = new HeroSoulTransferSuccWindow();
         win.visible = false;
         PopUpCenter.addPopUp(HeroSoulTransferSuccWindow.NAME,win,true,false,this.data);
         adt0 = new AutoLoadSwfAnimationADT();
         adt0.className = "heroSoulTransferSuccessAnimation";
         adt0.swfPath = "swfs/groupHero/hero_soul_transfer_animation.swf";
         adt0.stagePostion = win.stand.localToGlobal(new Point(win.stand.standMC.x,win.stand.standMC.y));
         win.visible = true;
         PopUpCenter.removePopUp(HeroSoulTransferSuccWindow.NAME);
         AppFacade.instance.sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,adt0);
         BehaviorManager.getInstance().addBehaviorAt(TimerCallBackBehavior,this,0.5,function():void
         {
            PopUpCenter.addPopUp(HeroSoulTransferSuccWindow.NAME,new HeroSoulTransferSuccWindow(),true,true,data);
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.UI_SOUL_TRNASFER_SUCCESS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.UI_SOUL_TRNASFER_SUCCESS:
               this.shine();
         }
      }
      
      private function get ui() : WindowOfHeroSoulTransfer
      {
         return this.viewComponent as WindowOfHeroSoulTransfer;
      }
   }
}

