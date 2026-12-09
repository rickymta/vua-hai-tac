package game.modules.equipmentExchange
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class ItemListUI extends UISprite
   {
      
      private var _bg:UISkin;
      
      public var slot:Slot;
      
      private var _rightContainer:Sprite;
      
      private var _needIntegralLabel:Label;
      
      private var _redStar:UISkin;
      
      private var _purpleStar:UISkin;
      
      private var _split:UISkin;
      
      public var exchangeBtn:Button;
      
      public var temId:int;
      
      public function ItemListUI()
      {
         super();
         this._bg = UIManager.getUISkin("board_bg");
         this._bg.setSize(140,70);
         this.addChild(this._bg);
         this.slot = new Slot();
         this.slot.x = 7;
         this.slot.y = 9;
         this.addChild(this.slot);
         this._rightContainer = new Sprite();
         this._rightContainer.x = 56;
         this._rightContainer.y = 4;
         this.addChild(this._rightContainer);
         this._needIntegralLabel = new Label("",TextFormatLib.format_verdana_0x00FF00_14px,null,true);
         this._needIntegralLabel.width = 70;
         this._needIntegralLabel.autoSize = "center";
         this._rightContainer.addChild(this._needIntegralLabel);
         this._redStar = UIManager.getUISkin("redStar");
         this._rightContainer.addChild(this._redStar);
         this._redStar.visible = false;
         this._purpleStar = UIManager.getUISkin("purpleStar");
         this._rightContainer.addChild(this._purpleStar);
         this._purpleStar.visible = false;
         this._split = UIManager.getUISkin("line2");
         this._split.width = 74;
         this._split.y = 22;
         this._rightContainer.addChild(this._split);
         this.exchangeBtn = new Button(Globalization.getString("equipmentExchange.5"),null,54,UIManager.getMultiUISkin("button_big"));
         this.exchangeBtn.x = 16;
         this.exchangeBtn.y = this._split.y + 7;
         this._rightContainer.addChild(this.exchangeBtn);
      }
      
      public function setData(param1:int, param2:int, param3:int) : void
      {
         this.temId = param1;
         var _loc4_:SlotTemplete = new SlotTemplete();
         _loc4_.tempID = param1;
         this.slot.setItem(_loc4_,false,false,false,false);
         this._needIntegralLabel.text = param2.toString();
         switch(param3)
         {
            case 1:
               this._redStar.visible = true;
               this._purpleStar.visible = false;
               this._redStar.x = this._needIntegralLabel.x + this._needIntegralLabel.width;
               break;
            case 2:
               this._redStar.visible = false;
               this._purpleStar.visible = true;
               this._purpleStar.x = this._needIntegralLabel.x + this._needIntegralLabel.width;
               break;
            default:
               this._redStar.visible = false;
               this._purpleStar.visible = false;
         }
      }
   }
}

