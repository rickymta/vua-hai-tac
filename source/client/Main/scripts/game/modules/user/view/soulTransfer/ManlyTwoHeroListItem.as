package game.modules.user.view.soulTransfer
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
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
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ManlyTwoHeroListItem extends UISprite
   {
      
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
      
      private var _data:Object;
      
      public var curData:Object;
      
      public function ManlyTwoHeroListItem()
      {
         super();
         this.addUI();
      }
      
      public function reset() : void
      {
      }
      
      public function refresh(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:uint = 0;
         this._data = param1;
         if(this._data)
         {
            if(MainData.getInstance().groupData.roleModle.htid == this._data.needHeroTid)
            {
               _loc2_ = MainData.getInstance().userData.uname;
            }
            else
            {
               _loc2_ = HeroDataUtil.indexHeroNameBytid(this._data.needHeroTid);
            }
            this.needRebirth.text = this._data.needDomineerlevel.toString() + Globalization.getString("ManlyModuleTxt.24");
            this.rebirthTipArea.showString = StringUtil.substitute(Globalization.getString("ManlyModuleTxt.25"),this._data.needDomineerlevel);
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
         this.transferButton = new Button(Globalization.getString("ManlyModuleTxt.33"),null,120,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.transferButton.x = 31;
         this.transferButton.y = 139;
         this.transferButton.width = 73;
         this.transferButton.height = 29;
         this.addChild(this.transferButton);
         this.needRebirth = new Label("Lv.10",TextFormatLib.format_0xff3232_12px,[FilterLib.glow_0x272727]);
         this.needRebirth.x = 56;
         this.needRebirth.y = 115;
         this.addChild(this.needRebirth);
         this.needSoul = new Label(Globalization.getString("ManlyModuleTxt.32"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needSoul.x = 55;
         this.needSoul.y = 97;
         this.addChild(this.needSoul);
         this.soulIcon = new Bitmap();
         this.soulIcon.x = 26;
         this.soulIcon.y = 82;
         this.addChild(this.soulIcon);
         this.rebirthIcon = UIManager.getUISkin("manlyTwoHeroShowItemIcon");
         this.rebirthIcon.x = 17;
         this.rebirthIcon.y = 93;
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
         AppFacade.instance.sendNotification(NoticeConst.LOOK_MANLY_TWO_HEROINFO,param1.currentTarget.parent.curData);
      }
   }
}

