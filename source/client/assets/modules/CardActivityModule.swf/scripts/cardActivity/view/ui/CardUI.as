package cardActivity.view.ui
{
   import flashx.textLayout.formats.TextAlign;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CardUI extends UISprite
   {
      
      private var _cardBg:Icon;
      
      public var _cardName:Label;
      
      public var _cardNum:Label;
      
      public var _cardID:int;
      
      public var _cardButton:Button;
      
      public var _cardCost:int;
      
      private var _ownIcon:UISkin;
      
      public function CardUI()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this._cardName = new Label("",TextFormatLib.format_0xf5ee36_12px);
         this._cardName.setText("",95);
         this._cardName.autoSize = "center";
         this._cardName.x = 45;
         this._cardName.y = 105;
         this._cardNum = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this._cardNum.x = 68;
         this._cardNum.y = 107;
         this._cardNum.width = 30;
         this._cardNum.autoSize = TextAlign.RIGHT;
         this._cardButton = new Button(Globalization.getString("cardActivityAct.7"),TextFormatLib.format_verdana_0xffed89_12px,70,UIManager.getMultiUISkin("btn_normal"));
      }
      
      public function setData(param1:int, param2:int, param3:int) : void
      {
         var cardCostStr:String = null;
         var cardCostArr:Array = null;
         var cardImg:String = null;
         var cardNum:int = 0;
         var cardID:int = param1;
         var _cardId:int = param2;
         var index:int = param3;
         this._cardID = cardID;
         cardCostStr = XmlManager.card_setXML.children().(@id == _cardId).attribute("cardCost");
         cardCostArr = cardCostStr.split("|");
         this._cardCost = cardCostArr[index];
         cardImg = XmlManager.itemsConf.children().item.(@id == _cardID).attribute("iconBig");
         this._cardName.text = XmlManager.itemsConf.children().item.(@id == _cardID).attribute("viewName");
         this._cardBg = new Icon();
         this._cardBg.setData(UrlManager.getItemImgUrl(cardImg),function():void
         {
            _cardBg.setSize(100,125);
         });
         addChild(this._cardBg);
         addChild(this._cardName);
         this._ownIcon = UIManager.getUISkin("ownIcon");
         addChild(this._ownIcon);
         this._ownIcon.x = -5;
         this._ownIcon.y = -8;
         cardNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(this._cardID));
         this._cardNum.text = String(cardNum);
         addChild(this._cardNum);
         if(cardNum == 0)
         {
            this._cardBg.filters = [FilterLib.enbaleFilter];
            this._cardNum.textColor = 16711680;
            this._ownIcon.visible = false;
         }
         else
         {
            this._cardBg.filters = null;
            this._cardNum.textColor = 16777215;
            this._ownIcon.visible = true;
         }
         addChild(this._cardButton);
         this._cardButton.x = 15;
         this._cardButton.y = 130;
      }
   }
}

