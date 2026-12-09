package kitchen.view.mc
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import kitchen.kitchenData.DishData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DishItem extends UISprite
   {
      
      private var _id:uint = 0;
      
      public var cookBtn:Button;
      
      public var sellBtn:Button;
      
      public var dishName:Label;
      
      public var unitPrice:Label;
      
      public var cost:Label;
      
      public var dishStock:Label;
      
      public var nextOpen:Label;
      
      public var dishIcon:Icon;
      
      public var dishLevel:Label;
      
      private var _bgSK:UISkin;
      
      public function DishItem()
      {
         super();
         this._bgSK = UIManager.getUISkin("board_bg");
         this._bgSK.width = 222;
         this._bgSK.height = 112;
         this.addChild(this._bgSK);
         this.cookBtn = new Button(Globalization.chufangzhizuo,null,62,UIManager.getMultiUISkin("btn_topMenu"));
         this.cookBtn.x = 50;
         this.cookBtn.y = 85;
         this.cookBtn.width = 60;
         this.addChild(this.cookBtn);
         this.cookBtn.setTextOffset(0,-1.6);
         this.sellBtn = new Button(Globalization.chufangmaichu,null,62,UIManager.getMultiUISkin("btn_topMenu"));
         this.sellBtn.x = 125;
         this.sellBtn.y = 85;
         this.sellBtn.width = 60;
         this.addChild(this.sellBtn);
         this.sellBtn.setTextOffset(0,-1.6);
         this.dishName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this.dishName.autoSize = "center";
         this.dishName.x = 80;
         this.dishName.width = 120;
         this.addChild(this.dishName);
         var _loc1_:Label = new Label(Globalization.chufangdanjia,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc1_.x = 85;
         _loc1_.y = 20;
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.chufangchengben,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 85;
         _loc2_.y = 40;
         this.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.chufangkucun,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 85;
         _loc3_.y = 60;
         this.addChild(_loc3_);
         this.unitPrice = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this.unitPrice.autoSize = "center";
         this.unitPrice.x = 125;
         this.unitPrice.y = 20;
         this.unitPrice.width = 90;
         this.addChild(this.unitPrice);
         this.cost = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this.cost.autoSize = "center";
         this.cost.x = 125;
         this.cost.y = 40;
         this.cost.width = 90;
         this.addChild(this.cost);
         this.dishStock = new Label("0",TextFormatLib.format_0x00FF00_12px_center_verdana,[FilterLib.glow_0x272727],false);
         this.dishStock.autoSize = "center";
         this.dishStock.x = 125;
         this.dishStock.y = 60;
         this.dishStock.width = 90;
         this.addChild(this.dishStock);
         this.nextOpen = new Label("",TextFormatLib.format_0xff0000_12px,[FilterLib.glow_0x272727],false);
         this.nextOpen.x = 35;
         this.nextOpen.y = 88;
         this.nextOpen.width = 160;
         this.addChild(this.nextOpen);
         this.dishIcon = new Icon();
         this.dishIcon.x = 15;
         this.dishIcon.y = 8;
         this.addChild(this.dishIcon);
         this.dishLevel = new Label("",TextFormatLib.format_0xFFFFFF_12px,null,true);
         this.dishLevel.y = 2;
         this.dishLevel.autoSize = "center";
         this.dishLevel.width = 142;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function setDishInfo(param1:DishData, param2:int) : void
      {
         this.id = param1.dishId;
         this.dishLevel.text = StringUtil.substitute(Globalization.chufangcaiyaodengji,param1.level);
         this.dishIcon.setData(UrlManager.getKitchenDishUrl(param1.dishImgUrl));
         this.dishIcon.setToolTip(param1.dishDesc);
         this.dishName.htmlText = StringUtil.substitute(Globalization.getString("kitchen.32"),param1.level,param1.dishName);
         this.unitPrice.text = param1.dishUnitPrice.toString();
         this.cost.text = param1.dishCost.toString();
         this.dishStock.text = param1.dishStockNum.toString();
         if(param2 >= param1.level)
         {
            this.setStatus(CookState.CURRENT_COOK,param1.level);
         }
         else
         {
            this.setStatus(CookState.NEXT_COOK,param1.level);
         }
      }
      
      public function dishRemove() : void
      {
         this.parent && this.parent.removeChild(this);
      }
      
      private function setStatus(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case CookState.CURRENT_COOK:
               this.cookBtn.visible = true;
               this.sellBtn.visible = true;
               this.nextOpen.visible = false;
               this._bgSK.filters = [];
               this.dishIcon.filters = [];
               break;
            case CookState.NEXT_COOK:
               this.cookBtn.visible = false;
               this.sellBtn.visible = false;
               this.nextOpen.visible = true;
               this.nextOpen.text = StringUtil.substitute(Globalization.chufangdengjitishi,param2);
               this._bgSK.filters = [FilterLib.enbaleFilter];
               this.dishIcon.filters = [FilterLib.enbaleFilter];
         }
      }
   }
}

