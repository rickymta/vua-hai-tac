package game.modules.user.view.soulTransfer
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import game.modules.user.view.ToolTipArea;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.SingleTextToolTipContent;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.HTMLForTextField;
   
   public class ListItemOfFreeTransfer extends UISprite
   {
      
      private var _data:HeroSoulTransferConfigData;
      
      public var hero_soul_transfer_free_back:UISkin;
      
      public var heroName:Label;
      
      public var headImg:ImageSelectAbleButton;
      
      public var transferButton:Button;
      
      public var needRebirth:Label;
      
      public var needSoul:Label;
      
      public var soulIcon:Bitmap;
      
      public var rebirthIcon:UISkin;
      
      public var tranferedIcon:Bitmap;
      
      public var soulTipArea:ToolTipArea;
      
      public var rebirthTipArea:ToolTipArea;
      
      public function ListItemOfFreeTransfer()
      {
         super();
         this.addUI();
      }
      
      public function reset() : void
      {
      }
      
      public function refresh(param1:HeroSoulTransferConfigData) : void
      {
         var _loc2_:String = null;
         var _loc3_:uint = 0;
         this._data = param1;
         if(this._data)
         {
            _loc2_ = HeroDataUtil.indexHeroNameBytid(this._data.needHeroTid);
            this.needRebirth.text = this._data.needHeroRebirth.toString() + HeroSoulTansferStringConst.soulTransfer_39;
            this.needSoul.text = this._data.costSoul.toString();
            if(param1.soulType == HeroSoulTransferConfigData.SOUL_ICON_TYPE_BLUE)
            {
               this.soulIcon.bitmapData = UIManager.getUISkin("hero_soul_blue_icon").bitmapData;
               this.soulTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_44,this._data.costSoul);
            }
            else
            {
               this.soulIcon.bitmapData = UIManager.getUISkin("hero_soul_icon").bitmapData;
               this.soulTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_45,this._data.costSoul);
            }
            this.rebirthTipArea.showString = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_46,this._data.needHeroRebirth);
            if(!this.headImg)
            {
               this.headImg = new ImageSelectAbleButton();
               this.addChild(this.headImg);
               this.headImg.x = 42;
               this.headImg.y = 29;
            }
            this.headImg.tid = this._data.needHeroTid;
            this.headImg.selectedAble = false;
            _loc3_ = HeroDataUtil.indexHeroNameColor(this._data.needHeroTid);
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
         }
      }
      
      private function iniUINotificationes() : void
      {
         this.transferButton.addEventListener(MouseEvent.CLICK,this.onTransferButtonClick);
      }
      
      private function addUI() : void
      {
         this.hero_soul_transfer_free_back = UIManager.getUISkin("hero_soul_transfer_free_back");
         this.hero_soul_transfer_free_back.x = 0;
         this.hero_soul_transfer_free_back.y = 0;
         this.addChild(this.hero_soul_transfer_free_back);
         this.heroName = new Label("heroName",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.heroName.x = 31;
         this.heroName.y = 9;
         this.addChild(this.heroName);
         this.transferButton = new Button(HeroSoulTansferStringConst.soulTransfer_4,null,120,UIManager.getMultiUISkin("button_big"));
         this.transferButton.x = 31;
         this.transferButton.y = 139;
         this.transferButton.width = 73;
         this.transferButton.height = 29;
         this.addChild(this.transferButton);
         this.needRebirth = new Label("Lv.10",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needRebirth.x = 56;
         this.needRebirth.y = 115;
         this.addChild(this.needRebirth);
         this.needSoul = new Label("20000",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needSoul.x = 55;
         this.needSoul.y = 87;
         this.addChild(this.needSoul);
         this.soulIcon = new Bitmap();
         this.soulIcon.x = 26;
         this.soulIcon.y = 82;
         this.addChild(this.soulIcon);
         this.rebirthIcon = UIManager.getUISkin("hero_soul_rebirth");
         this.rebirthIcon.x = 27;
         this.rebirthIcon.y = 108;
         this.addChild(this.rebirthIcon);
         this.tranferedIcon = new Bitmap();
         this.tranferedIcon.x = 1;
         this.tranferedIcon.y = -6;
         this.addChild(this.tranferedIcon);
         this.soulTipArea = new ToolTipArea(71,27);
         this.soulTipArea.x = 26;
         this.soulTipArea.y = 82;
         this.addChild(this.soulTipArea);
         this.soulTipArea.tooltipClass = SingleTextToolTipContent;
         this.rebirthTipArea = new ToolTipArea(71,27);
         this.rebirthTipArea.x = 26;
         this.rebirthTipArea.y = 108;
         this.addChild(this.rebirthTipArea);
         this.rebirthTipArea.tooltipClass = SingleTextToolTipContent;
         this.iniUINotificationes();
      }
      
      private function removeUI() : void
      {
      }
      
      protected function onTransferButtonClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         AppFacade.instance.sendNotification(NoticeConst.UI_SOUL_TRNASFER_SHOW_WINDOW,this._data);
      }
   }
}

