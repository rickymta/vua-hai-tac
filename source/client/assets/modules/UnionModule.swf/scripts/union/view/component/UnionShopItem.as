package union.view.component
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
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class UnionShopItem extends UISprite
   {
      
      private var solt:UnionShopIcon;
      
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
      
      public function UnionShopItem(param1:Boolean = false)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("unionShopItemBg");
         _loc2_.width = 178;
         _loc2_.height = 73;
         addChild(_loc2_);
         this.comBorder = UIManager.getUISkin("unionShopItemBorder");
         this.comBorder.x = -2;
         this.comBorder.y = -5;
         addChild(this.comBorder);
         this.isMShop = param1;
         this.solt = new UnionShopIcon();
         this.solt.x = 10;
         this.solt.y = 13;
         addChild(this.solt);
         this.itemNameLb = new Label("",null,null,false);
         this.itemNameLb.x = 60;
         this.itemNameLb.y = 5;
         addChild(this.itemNameLb);
         var _loc3_:UISkin = UIManager.getUISkin("unionShopBuildIcon");
         _loc3_.x = this.itemNameLb.x + 22;
         _loc3_.y = 29;
         addChild(_loc3_);
         this.itemCostLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.itemCostLb.x = _loc3_.x + 15;
         this.itemCostLb.y = 25;
         addChild(this.itemCostLb);
         this.buyButton = new Button(Globalization.getString("union.45"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.buyButton.setTextOffset(0,-1);
         this.buyButton.x = _loc3_.x;
         this.buyButton.y = 45;
         addChild(this.buyButton);
         this.buyButton.addEventListener(MouseEvent.CLICK,this.buyItemHandler);
         this.sellZeroIcon = UIManager.getUISkin("unionShopHaveBuyIcon");
         this.sellZeroIcon.x = 10;
         this.sellZeroIcon.y = 15;
         addChild(this.sellZeroIcon);
         this.sellZeroIcon.visible = false;
         this.nextBuyIcon = UIManager.getUISkin("unionShopNextLvBuyIcon");
         this.nextBuyIcon.x = -10;
         this.nextBuyIcon.y = -5;
         addChild(this.nextBuyIcon);
         this.nextBuyIcon.visible = false;
      }
      
      private function buyItemHandler(param1:MouseEvent) : void
      {
         if(this.isMShop)
         {
            AppFacade.instance.sendNotification(NoticeConst.TELL_MYSTERY_SHOP_BUY,param1.target.parent);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.TELL_UNION_SHOP_BUY,param1.target.parent);
         }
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
      
      public function setInfo(param1:Object, param2:Boolean = false) : void
      {
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         this.itemId = int(param1.itemid);
         var _loc4_:* = ItemManager.getInstance().getItemTemplate(String(this.itemId));
         var _loc5_:SlotTemplete = new SlotTemplete();
         _loc5_.tempID = this.itemId;
         if(param2)
         {
            _loc5_.num = int(param1.num);
            this.sellNum = int(param1.num);
         }
         else if(this.refreshItemArr)
         {
            if(this.refreshItemArr.length == 0)
            {
               this.getArrinfo();
               _loc6_ = this.refreshItemArr.indexOf(this.itemId);
               if(_loc6_ != -1)
               {
                  _loc5_.num = int(this.refreshNumArr[_loc6_]);
                  this.sellNum = int(this.refreshNumArr[_loc6_]);
               }
               else
               {
                  _loc5_.num = int(param1.num);
                  this.sellNum = int(param1.num);
               }
            }
            else
            {
               _loc6_ = this.refreshItemArr.indexOf(this.itemId);
               if(_loc6_ != -1)
               {
                  _loc5_.num = int(this.refreshNumArr[_loc6_]);
                  this.sellNum = int(this.refreshNumArr[_loc6_]);
               }
               else
               {
                  _loc5_.num = int(param1.num);
                  this.sellNum = int(param1.num);
               }
            }
         }
         else
         {
            this.getArrinfo();
            _loc6_ = this.refreshItemArr.indexOf(this.itemId);
            if(_loc6_ != -1)
            {
               _loc5_.num = int(this.refreshNumArr[_loc6_]);
               this.sellNum = int(this.refreshNumArr[_loc6_]);
            }
            else
            {
               _loc5_.num = int(param1.num);
               this.sellNum = int(param1.num);
            }
         }
         this.singlePrice = int(param1.cost);
         this.solt.setItem(_loc5_,false,false,false,false);
         switch(_loc4_.quality)
         {
            case 1:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(ColorLib.white));
               break;
            case 2:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(45056));
               break;
            case 3:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(43263));
               break;
            case 4:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(ColorLib.orange));
               break;
            case 5:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(12255232));
               break;
            case 6:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(16515327));
               break;
            case 7:
               _loc3_ = MessageReceive.addColorId(_loc4_.name,MessageReceive.parseColor(16739584));
         }
         this.itemNameLb.htmlText = _loc3_;
         this.itemNameLb.width = 110;
         this.itemNameLb.height = 21;
         this.itemNameLb.autoSize = "center";
         if(param2)
         {
            this.itemCostLb.text = String(param1.cost) + Globalization.getString("unionShop.38");
         }
         else
         {
            _loc7_ = param1.cost * this.sellNum;
            this.itemCostLb.text = String(_loc7_);
         }
      }
   }
}

