package underGround.view.ui
{
   import game.items.ItemManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class BidSucHistoryComp extends UISprite
   {
      
      public var stIcon:Slot;
      
      private var itNameLb:Label;
      
      private var highPriceCp:GoldComp;
      
      private var highNameLb:Label;
      
      private var redSK:UISkin;
      
      private var dealIcon:UISkin;
      
      private var nameSp:UISprite;
      
      public function BidSucHistoryComp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.redSK = UIManager.getUISkin("bg_underGround");
         this.redSK.width = 340;
         this.redSK.height = 60;
         addChild(this.redSK);
         this.stIcon = new Slot();
         this.stIcon.x = this.redSK.x + 6;
         this.stIcon.y = this.redSK.y + 5;
         addChild(this.stIcon);
         this.nameSp = new UISprite();
         this.nameSp.x = this.redSK.x + 258;
         this.nameSp.y = this.redSK.y + 20;
         addChild(this.nameSp);
         this.itNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.itNameLb.x = this.redSK.x + 57;
         this.itNameLb.y = this.redSK.y + 20;
         addChild(this.itNameLb);
         this.highPriceCp = new GoldComp();
         this.highPriceCp.x = this.redSK.x + 146 + 36;
         this.highPriceCp.y = this.redSK.y + 22;
         addChild(this.highPriceCp);
         this.highNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.nameSp.addChild(this.highNameLb);
         this.dealIcon = UIManager.getUISkin("underGroundDeal");
         this.dealIcon.x = this.redSK.x + 90;
         this.dealIcon.y = this.redSK.y + 2;
         addChild(this.dealIcon);
      }
      
      public function refreshItemShowData(param1:Object) : void
      {
         var _loc11_:String = null;
         var _loc2_:String = param1.current_top_price;
         var _loc3_:String = param1.uname;
         var _loc4_:int = int(param1.server_id);
         var _loc5_:int = int(param1.item_id);
         var _loc6_:int = int(param1.num);
         var _loc7_:SlotTemplete = new SlotTemplete();
         var _loc8_:* = ItemManager.getInstance().getItemTemplate(String(_loc5_));
         var _loc9_:String = param1.server_name;
         _loc7_.tempID = _loc5_;
         _loc7_.num = _loc6_;
         this.itNameLb.text = _loc8_.name + "*" + _loc6_.toString();
         this.stIcon.setItem(_loc7_,false,false,false,false);
         this.highPriceCp.refreshGoldNum(int(_loc2_));
         var _loc10_:int = _loc3_.indexOf(".s");
         if(_loc10_ == -1)
         {
            this.highNameLb.text = _loc3_ + ".s" + _loc4_;
         }
         else
         {
            _loc11_ = _loc3_.slice(0,_loc10_);
            this.highNameLb.text = _loc11_ + ".s" + _loc4_;
         }
         this.nameSp.setToolTip(_loc9_);
      }
   }
}

