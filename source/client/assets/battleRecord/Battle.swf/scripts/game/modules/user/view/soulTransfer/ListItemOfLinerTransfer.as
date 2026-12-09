package game.modules.user.view.soulTransfer
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.modules.task.model.TeamTools;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.ToolTipArea;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.SingleTextToolTipContent;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ListItemOfLinerTransfer extends UISprite
   {
      
      private var _data:HeroSoulTransferConfigData;
      
      public var back:UISkin;
      
      public var soul:Bitmap;
      
      public var heart:UISkin;
      
      public var gotoCopyButton:Button;
      
      public var transferButton:Button;
      
      public var needSoul:Label;
      
      public var needRebirth:Label;
      
      public var heroName:Label;
      
      public var tranferedIcon:Bitmap;
      
      public var heroStandAnimation:HeroStandAnimationWithToolTip;
      
      public var soulTipArea:ToolTipArea;
      
      public var rebirthTipArea:ToolTipArea;
      
      public function ListItemOfLinerTransfer()
      {
         super();
         this.addUI();
         this.iniUINotificationes();
      }
      
      public function reset() : void
      {
      }
      
      public function refresh(param1:HeroSoulTransferConfigData) : void
      {
         this._data = param1;
         if(this._data.soulType == HeroSoulTransferConfigData.SOUL_ICON_TYPE_BLUE)
         {
            this.soul.bitmapData = UIManager.getUISkin("hero_soul_blue_icon").bitmapData;
            this.soulTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_44,this._data.costSoul);
         }
         else
         {
            this.soul.bitmapData = UIManager.getUISkin("hero_soul_icon").bitmapData;
            this.soulTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_45,this._data.costSoul);
         }
         this.needSoul.text = this._data.costSoul.toString();
         this.needRebirth.text = this._data.needHeroRebirth.toString() + HeroSoulTansferStringConst.soulTransfer_39;
         this.heroStandAnimation.tooltipClass = HeroSoulTransferPropertyToolTip;
         this.heroStandAnimation.refresh(this._data.needHeroTid);
         if(this._data.transfered)
         {
            this.gotoCopyButton.enabled = false;
         }
         else
         {
            this.gotoCopyButton.enabled = true;
         }
         if(this._data.needPastCopyid == 0)
         {
            this.gotoCopyButton.visible = false;
            this.transferButton.x = 74;
            this.transferButton.y = 338;
         }
         else
         {
            this.gotoCopyButton.visible = true;
            this.gotoCopyButton.x = 114;
            this.gotoCopyButton.y = 338;
            this.transferButton.x = 33;
            this.transferButton.y = 338;
            if(MainData.getInstance().heroCopyData.copyIsPassed(this._data.needPastCopyid))
            {
               this.gotoCopyButton.enabled = false;
               this.gotoCopyButton.text = HeroSoulTansferStringConst.soulTransfer_53;
            }
            else
            {
               this.gotoCopyButton.enabled = true;
               this.gotoCopyButton.text = HeroSoulTansferStringConst.soulTransfer_5;
            }
         }
         var _loc2_:String = HeroDataUtil.indexHeroNameBytid(this._data.needHeroTid);
         var _loc3_:uint = HeroDataUtil.indexHeroNameColor(this._data.needHeroTid);
         if(_loc3_ == 16777215)
         {
            this.heroName.text = _loc2_;
         }
         else
         {
            this.heroName.htmlText = HTMLForTextField.getFontTag(_loc2_,_loc3_,12,"Verdana");
         }
         this.heroName.x = this.getBounds(this).width / 2 - this.heroName.getBounds(this).width / 2;
         if(param1.transfered)
         {
            this.tranferedIcon.bitmapData = UIManager.getUISkin("hero_soul_transfer_already").bitmapData;
         }
         else
         {
            this.tranferedIcon.bitmapData = null;
         }
         this.rebirthTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_46,this._data.needHeroRebirth);
      }
      
      private function iniUINotificationes() : void
      {
         this.gotoCopyButton.addEventListener(MouseEvent.CLICK,this.onGoToCopyButtonClick);
         this.transferButton.addEventListener(MouseEvent.CLICK,this.onTransferButtonClick);
      }
      
      private function addUI() : void
      {
         this.back = UIManager.getUISkin("hero_soul_transfer_line_back");
         this.back.x = 2;
         this.back.y = -5;
         this.addChild(this.back);
         this.soul = new Bitmap();
         this.soul.x = 21;
         this.soul.y = 26;
         this.soulTipArea = new ToolTipArea(71,27);
         this.soulTipArea.x = 21;
         this.soulTipArea.y = 26;
         this.addChild(this.soulTipArea);
         this.soulTipArea.tooltipClass = SingleTextToolTipContent;
         this.addChild(this.soul);
         this.heart = UIManager.getUISkin("hero_soul_rebirth");
         this.heart.x = 23;
         this.heart.y = 55;
         this.addChild(this.heart);
         this.rebirthTipArea = new ToolTipArea(71,27);
         this.rebirthTipArea.x = 23;
         this.rebirthTipArea.y = 55;
         this.addChild(this.rebirthTipArea);
         this.rebirthTipArea.tooltipClass = SingleTextToolTipContent;
         this.transferButton = new Button(HeroSoulTansferStringConst.soulTransfer_4,null,120,UIManager.getMultiUISkin("button_big"));
         this.transferButton.x = 33;
         this.transferButton.y = 338;
         this.transferButton.width = 69;
         this.transferButton.height = 28;
         this.addChild(this.transferButton);
         this.gotoCopyButton = new Button(HeroSoulTansferStringConst.soulTransfer_5,null,120,UIManager.getMultiUISkin("button_big"));
         this.gotoCopyButton.x = 114;
         this.gotoCopyButton.y = 338;
         this.gotoCopyButton.width = 67;
         this.gotoCopyButton.height = 28;
         this.addChild(this.gotoCopyButton);
         this.needSoul = new Label("20000",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needSoul.x = 52;
         this.needSoul.y = 30;
         this.needSoul.mouseEnabled = false;
         this.needSoul.mouseWheelEnabled = false;
         this.addChild(this.needSoul);
         this.needRebirth = new Label("Lv.10",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needRebirth.x = 53;
         this.needRebirth.y = 57;
         this.needRebirth.mouseEnabled = false;
         this.needRebirth.mouseWheelEnabled = false;
         this.addChild(this.needRebirth);
         this.heroName = new Label("heroName",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.heroName.x = 69;
         this.heroName.y = 84;
         this.heroName.mouseEnabled = false;
         this.heroName.mouseWheelEnabled = false;
         this.addChild(this.heroName);
         this.heroStandAnimation = new HeroStandAnimationWithToolTip();
         this.heroStandAnimation.x = 51;
         this.heroStandAnimation.y = 78;
         this.addChild(this.heroStandAnimation);
         this.tranferedIcon = new Bitmap();
         this.addChild(this.tranferedIcon);
      }
      
      private function removeUI() : void
      {
      }
      
      protected function onTransferButtonClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         AppFacade.instance.sendNotification(NoticeConst.UI_SOUL_TRNASFER_SHOW_WINDOW,this._data);
      }
      
      protected function onGoToCopyButtonClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(TeamTools.isMopup())
         {
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.UI_SOUL_TRNASFER_GO_COPY,this._data);
      }
   }
}

