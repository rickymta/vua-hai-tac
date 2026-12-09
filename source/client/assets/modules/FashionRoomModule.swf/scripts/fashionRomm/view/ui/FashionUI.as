package fashionRomm.view.ui
{
   import flashx.textLayout.formats.TextAlign;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class FashionUI extends UISprite
   {
      
      public var _fashionBg:Icon;
      
      public var _fashionName:Label;
      
      public var _fashionNum:Label;
      
      public var _fashionID:int;
      
      public var _fashionButton:Button;
      
      public var fashionItemid:Number;
      
      public var fashionStatus:int;
      
      public var uiBg:UISkin;
      
      public var ungetBg:UISkin;
      
      public var mc:IconInfoMC;
      
      public var fashionPos:int;
      
      public var heroStand:HeroStandAnimationWithToolTip;
      
      public var model:HeroDetailData;
      
      private var modelName:String;
      
      public var nameIcon:Icon;
      
      private var dressIcon:UISkin;
      
      public var compositionBtn:Button;
      
      public function FashionUI()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this.uiBg = UIManager.getUISkin("getFashionBg");
         this.ungetBg = UIManager.getUISkin("unGetBg");
         this.dressIcon = UIManager.getUISkin("FashionRoomdress");
         this.dressIcon.x = -7;
         this.dressIcon.y = -87;
         this._fashionName = new Label("",TextFormatLib.format_0xf5ee36_12px);
         this._fashionName.setText("",95);
         this._fashionName.autoSize = "center";
         this._fashionName.x = 30;
         this._fashionName.y = -65;
         this._fashionNum = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this._fashionNum.x = 68;
         this._fashionNum.y = 107;
         this._fashionNum.width = 30;
         this._fashionNum.autoSize = TextAlign.RIGHT;
         this._fashionButton = new Button(Globalization.getString("fashionRoom.13"),TextFormatLib.format_verdana_0xffed89_12px,65,UIManager.getMultiUISkin("btn_topMenu"));
         this._fashionButton.setTextOffset(0,-2);
         this.compositionBtn = new Button(Globalization.getString("rondombox.4"),TextFormatLib.format_verdana_0xffed89_12px,65,UIManager.getMultiUISkin("btn_topMenu"));
         this.compositionBtn.setTextOffset(0,-2);
         this.heroStand = new HeroStandAnimationWithToolTip();
         this.heroStand.x = 30;
         this.heroStand.y = -80;
      }
      
      public function setData(param1:int, param2:Object, param3:int) : void
      {
         var picture:String = null;
         var modelNameStr:String = null;
         var modleArr:Array = null;
         var cardImg:String = null;
         var fId:int = param1;
         var curObj:Object = param2;
         var showId:int = param3;
         this.model = HeroDetailData(curObj);
         this._fashionID = fId;
         this.modelName = "";
         picture = XmlManager.itemsConf.children().item.(@id == _fashionID).attribute("fathionroomShow");
         if(picture != "")
         {
            this.nameIcon = new Icon();
            this.nameIcon.setData(UrlManager.getItemImgUrl(picture));
         }
         if(this._fashionID > 6)
         {
            modelNameStr = XmlManager.itemsConf.children().item.(@id == _fashionID).attribute("canDressHero");
            modleArr = modelNameStr.split("|");
            this.modelName = modleArr[1];
            if(this.modelName != "")
            {
               this.heroStand.refreshWithSWFName(this.modelName,this.model.htid);
               CustomToolTipManager.instance.remove(this.heroStand);
            }
            else
            {
               this.heroStand.refresh(this.model.htid);
            }
         }
         else if(this._fashionID == 0)
         {
            this.heroStand.refresh(this.model.htid);
         }
         else
         {
            cardImg = XmlManager.fashionPrizeXML.children().(@ungetid == _fashionID).attribute("ungetShow");
            this._fashionBg = new Icon();
            this._fashionBg.setData(UrlManager.getItemImgUrl(cardImg));
         }
         if(this._fashionID == showId)
         {
            this._fashionButton.filters = [FilterLib.enbaleFilter];
            this._fashionButton.mouseChildren = false;
            this._fashionButton.mouseEnabled = false;
            this.ungetBg.visible = false;
            this.dressIcon.visible = true;
         }
         else if(this._fashionID <= 6 && this._fashionID != 0)
         {
            this._fashionButton.visible = false;
            this.compositionBtn.visible = false;
            this.uiBg = UIManager.getUISkin("ungetFashionBg");
            this.ungetBg.visible = true;
            this.dressIcon.visible = false;
         }
         else
         {
            this._fashionButton.filters = [];
            this._fashionButton.mouseChildren = true;
            this._fashionButton.mouseEnabled = true;
            this.ungetBg.visible = false;
            this.dressIcon.visible = false;
         }
         this.ungetBg.x = 30;
         this.uiBg.y = -80;
         addChild(this.uiBg);
         if(this._fashionBg != null)
         {
            this._fashionBg.x = 30;
            this._fashionBg.y = -30;
            addChild(this._fashionBg);
         }
         this.addChild(this.heroStand);
         if(this.nameIcon != null)
         {
            addChild(this.nameIcon);
            this.nameIcon.x = 50;
            this.nameIcon.y = -65;
         }
         addChild(this._fashionButton);
         addChild(this.ungetBg);
         addChild(this.dressIcon);
         if(this.modelName != "")
         {
            this._fashionButton.x = 15;
            this._fashionButton.y = 130;
            this.compositionBtn.x = 90;
            this.compositionBtn.y = this._fashionButton.y;
         }
         else
         {
            this._fashionButton.x = 55;
            this._fashionButton.y = 130;
            this.compositionBtn.visible = false;
         }
         addChild(this.compositionBtn);
      }
   }
}

