package matchBall.view
{
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class ExchangeCompItem extends UISprite
   {
      
      private var solt:Slot;
      
      private var itemNameLb:Label;
      
      public var buyButton:Button;
      
      public var itemId:int;
      
      private var itemCostLb:Label;
      
      public var sellZeroIcon:UISkin;
      
      public var nextBuyIcon:UISkin;
      
      public var singlePrice:int;
      
      public var sellNum:int;
      
      private var comBorder:UISkin;
      
      private var isMShop:Boolean;
      
      private var refreshItemArr:Array;
      
      private var refreshNumArr:Array;
      
      public var itemIndex:int;
      
      public function ExchangeCompItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("unionShopItemBg");
         _loc1_.width = 178;
         _loc1_.height = 73;
         addChild(_loc1_);
         this.comBorder = UIManager.getUISkin("unionShopItemBorder");
         this.comBorder.x = -2;
         this.comBorder.y = -5;
         addChild(this.comBorder);
         this.solt = new Slot();
         this.solt.x = 10;
         this.solt.y = 13;
         addChild(this.solt);
         this.itemNameLb = new Label("",null,null,false);
         this.itemNameLb.x = 60;
         this.itemNameLb.y = 5;
         addChild(this.itemNameLb);
         var _loc2_:UISkin = UIManager.getUISkin("elementBallLittleIcon");
         _loc2_.x = this.itemNameLb.x + 30;
         _loc2_.y = 27;
         addChild(_loc2_);
         this.itemCostLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.itemCostLb.x = _loc2_.x + 18;
         this.itemCostLb.y = 25;
         addChild(this.itemCostLb);
         this.buyButton = new Button(Globalization.getString("equipmentExchange.5"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.buyButton.setTextOffset(0,-1);
         this.buyButton.x = _loc2_.x;
         this.buyButton.y = 45;
         addChild(this.buyButton);
         this.buyButton.addEventListener(MouseEvent.CLICK,this.buyItemHandler);
      }
      
      private function buyItemHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.EXCHANGE_BALL_TELL,param1.target.parent);
      }
      
      private function getArrinfo() : void
      {
         var _loc1_:String = XmlManager.unionShopXml.guild_shop.attribute("refersh_items");
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:Array = [];
         this.refreshItemArr = [];
         this.refreshNumArr = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_].split("|");
            this.refreshItemArr.push(int(_loc3_[0]));
            this.refreshNumArr.push(int(_loc3_[3]));
            _loc4_++;
         }
      }
      
      public function setInfo(param1:Object) : void
      {
         var _loc2_:String = null;
         this.itemIndex = param1.index;
         this.itemId = int(param1.itemid);
         var _loc3_:* = ItemManager.getInstance().getItemTemplate(String(this.itemId));
         var _loc4_:SlotTemplete = new SlotTemplete();
         _loc4_.tempID = this.itemId;
         _loc4_.num = int(1);
         this.singlePrice = int(param1.cost);
         this.solt.setItem(_loc4_,false,false,false,false);
         switch(_loc3_.quality)
         {
            case 1:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(ColorLib.white));
               break;
            case 2:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(45056));
               break;
            case 3:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(43263));
               break;
            case 4:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(ColorLib.orange));
               break;
            case 5:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(12255232));
               break;
            case 6:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(16515327));
               break;
            case 7:
               _loc2_ = MessageReceive.addColorId(_loc3_.name,MessageReceive.parseColor(16739584));
         }
         this.itemNameLb.htmlText = _loc2_;
         this.itemNameLb.width = 110;
         this.itemNameLb.height = 21;
         this.itemNameLb.autoSize = "center";
         this.itemCostLb.text = String(param1.cost);
      }
   }
}

