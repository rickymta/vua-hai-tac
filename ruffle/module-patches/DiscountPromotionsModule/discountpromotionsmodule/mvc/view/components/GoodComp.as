package discountpromotionsmodule.mvc.view.components
{
   import discountpromotionsmodule.mvc.model.vo.GoodVO;
   import discountpromotionsmodule.mvc.view.utils.GL;
   import discountpromotionsmodule.mvc.view.utils.Texture;
   import flash.text.TextFieldAutoSize;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   
   public class GoodComp extends UISprite
   {
      
      public static const BTN_BUY:String = "btnBuyGoodComp";
      
      private var _slot:Slot;
      
      private var _goodLimit:Label;
      
      private var _goodName:Label;
      
      private var _originalCost:Label;
      
      private var _cost:Label;
      
      private var _cd:Label;
      
      private var _buyLimit:UISprite;
      
      private var _discount:UISprite;
      
      private var _data:GoodVO;
      
      public function GoodComp()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin(Texture.BG_HERO_NORMAL)) as UISkin;
         _loc1_.setSize(193,127);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.HONOUR_BORDER)) as UISkin;
         _loc2_.setSize(193,127);
         this._slot = addChild(new Slot()) as Slot;
         this._slot.x = this._slot.y = 10;
         this._goodLimit = addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this._goodLimit.x = 19;
         this._goodLimit.y = 69;
         this._goodLimit.width = 46;
         this._goodLimit.autoSize = TextFieldAutoSize.CENTER;
         this._goodName = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goodName.x = 63;
         this._goodName.y = 9;
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.LINE2)) as UISkin;
         _loc3_.x = 59;
         _loc3_.y = 27;
         _loc3_.setSize(110,2);
         var _loc4_:Label = addChild(new Label(GL.ORIGINAL_COST + ":",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         _loc4_.x = 62;
         _loc4_.y = 30;
         this._originalCost = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._originalCost.x = 106;
         this._originalCost.y = 31;
         var _loc5_:Label = addChild(new Label(GL.GOLD,TextFormatLib.format_0xFFFFFF_12px)) as Label;
         _loc5_.x = 140;
         _loc5_.y = 30;
         var _loc6_:UISkin = addChild(UIManager.getUISkin(Texture.DEL_LINE)) as UISkin;
         _loc6_.x = 60;
         _loc6_.y = 35;
         var _loc7_:Label = addChild(new Label(GL.COST + ":",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc7_.x = 62;
         _loc7_.y = 50;
         this._cost = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._cost.x = 110;
         this._cost.y = 51;
         _loc5_ = addChild(new Label(GL.GOLD,TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc5_.x = 140;
         _loc5_.y = 50;
         var _loc8_:Label = addChild(new Label(GL.CD,TextFormatLib.format_0x00FF00_12px)) as Label;
         _loc8_.x = 102;
         _loc8_.y = 69;
         this._cd = addChild(new Label("",TextFormatLib.format_0xFF0000_12px)) as Label;
         this._cd.x = 131;
         this._cd.y = 70;
         _loc3_ = addChild(UIManager.getUISkin(Texture.LINE2)) as UISkin;
         _loc3_.x = 4;
         _loc3_.y = 88;
         _loc3_.setSize(186,2);
         var _loc9_:Label = addChild(new Label(GL.CAN_BUY,TextFormatLib.format_0x00FF00_14px)) as Label;
         _loc9_.x = 5;
         _loc9_.y = 96;
         this._buyLimit = addChild(new UISprite()) as UISprite;
         this._buyLimit.x = 114;
         this._buyLimit.y = 96;
         var _loc10_:Label = addChild(new Label(GL.UNIT,TextFormatLib.format_0x00FF00_14px)) as Label;
         _loc10_.x = 106;
         _loc10_.y = 96;
         var _loc11_:Button = addChild(new Button(GL.SNAP_UP,null,60)) as Button;
         _loc11_.x = 124;
         _loc11_.y = 92;
         _loc11_.name = BTN_BUY;
         var _loc12_:UISkin = addChild(UIManager.getUISkin(Texture.DISCOUNT_BG)) as UISkin;
         _loc12_.x = 125;
         _loc12_.y = -9;
         this._discount = addChild(new UISprite()) as UISprite;
      }
      
      public function updateData(param1:GoodVO) : void
      {
         var _loc3_:UISkin = null;
         var _loc4_:UISkin = null;
         this._data = param1;
         var _loc2_:SlotTemplete = new SlotTemplete();
         _loc2_.tempID = param1.IItem.id;
         this._slot.setItem(_loc2_,false,false,false,false);
         this.goodLimitUpdate(param1);
         this._goodName.htmlText = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.IItem.quality)) + "\'>" + param1.IItem.name + "</font>";
         this._originalCost.text = param1.originalCost;
         this._cost.text = param1.cost;
         this._discount.dispose();
         var _loc5_:int = param1.discount.length;
         if(_loc5_ == 1)
         {
            this._discount.x = 164;
            this._discount.y = 12;
         }
         else
         {
            this._discount.x = 161;
            this._discount.y = 9;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = this._discount.addChild(UIManager.getUISkin(Texture.DISCOUNT + param1.discount.charAt(_loc6_))) as UISkin;
            if(_loc6_)
            {
               _loc4_ = this._discount.getChildAt(_loc6_ - 1) as UISkin;
               _loc3_.x = _loc4_.x + _loc4_.width - 11;
               _loc3_.y = _loc4_.y + _loc4_.height - 11;
            }
            _loc6_++;
         }
      }
      
      public function goodLimitUpdate(param1:GoodVO) : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         var _loc5_:int = 0;
         if(param1.limit)
         {
            this._goodLimit.htmlText = StringUtil.substitute(GL.REMAINDER,param1.remainder);
         }
         else
         {
            this._goodLimit.htmlText = GL.INFINITY;
         }
         this._buyLimit.dispose();
         var _loc4_:int = String(param1.canBuy).length;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = this._buyLimit.addChild(UIManager.getUISkin(Texture.LIMIT + String(param1.canBuy).charAt(_loc5_))) as UISkin;
            if(_loc5_)
            {
               _loc3_ = this._buyLimit.getChildAt(_loc5_ - 1) as UISkin;
               _loc2_.x = _loc3_.x + _loc3_.width - 4;
            }
            _loc5_++;
         }
         this._buyLimit.x = 64 + (40 - this._buyLimit.width >> 1);
      }
      
      public function get cd() : Label
      {
         return this._cd;
      }
      
      public function get data() : GoodVO
      {
         return this._data;
      }
      
      public function set data(param1:GoodVO) : void
      {
         this._data = param1;
         this.goodLimitUpdate(param1);
      }
   }
}

