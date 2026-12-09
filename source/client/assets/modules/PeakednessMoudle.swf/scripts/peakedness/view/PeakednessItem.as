package peakedness.view
{
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PeakednessItem extends UISprite
   {
      
      public static const RechargeItem:String = "RechargeItem";
      
      public var slotItem:Slot;
      
      public var itemName:Label;
      
      public var costTxt:Label;
      
      public var getBtn:Button;
      
      public var itemTxt:Label;
      
      public var itemArr:Array = [];
      
      public var itemId:int;
      
      public var times:int;
      
      public var costInt:int;
      
      public var type:int;
      
      public function PeakednessItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.x = 10;
         _loc1_.y = 10;
         _loc1_.setSize(160,100);
         addChild(_loc1_);
         this.slotItem = new Slot();
         this.slotItem.x = 20;
         this.slotItem.y = 27;
         addChild(this.slotItem);
         this.itemName = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.itemName.x = 65;
         this.itemName.y = 20;
         this.itemName.width = 100;
         this.itemName.autoSize = "center";
         addChild(this.itemName);
         this.costTxt = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.costTxt.x = 65;
         this.costTxt.y = 40;
         this.costTxt.width = 100;
         this.costTxt.autoSize = "center";
         addChild(this.costTxt);
         this.getBtn = new Button(Globalization.getString("peakednessModule.2"),TextFormatLib.format_0xFFB932_12px_songti,60,UIManager.getMultiUISkin("btn_normal"));
         this.getBtn.x = 85;
         this.getBtn.y = 60;
         addChild(this.getBtn);
         this.itemTxt = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.itemTxt.x = 20;
         this.itemTxt.y = 90;
         this.itemTxt.width = 144;
         this.itemTxt.autoSize = "center";
         addChild(this.itemTxt);
      }
      
      public function setdata(param1:Object) : void
      {
         this.itemId = param1.id;
         this.itemArr = String(param1.item_id).split("|");
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(this.itemArr[0]);
         var _loc3_:SlotTemplete = new SlotTemplete();
         _loc3_.tempID = this.itemArr[0];
         _loc3_.num = this.itemArr[1];
         this.slotItem.setItem(_loc3_,false,false,true,false);
         var _loc4_:uint = uint(ItemQualityInfo.getQualityColor(_loc2_.quality));
         this.itemName.textColor = _loc4_;
         this.itemName.text = _loc2_.name;
         this.costInt = int(param1.cost_num);
         this.times = int(param1.exchange_limit_time);
         this.type = int(param1.exchange_limit_type);
         this.costTxt.text = StringUtil.substitute(Globalization.getString("peakednessModule.3"),param1.cost_num);
         if(param1.exchange_limit_type != 0)
         {
            if(this.times == 0)
            {
               this.getBtn.enabled = false;
            }
            else
            {
               this.getBtn.enabled = true;
            }
         }
         if(param1.exchange_limit_type == 0)
         {
            this.itemTxt.text = Globalization.getString("peakednessModule.4");
         }
         else if(param1.exchange_limit_type == 1)
         {
            this.itemTxt.text = StringUtil.substitute(Globalization.getString("peakednessModule.5"),param1.exchange_limit_time);
         }
         else
         {
            this.itemTxt.text = StringUtil.substitute(Globalization.getString("peakednessModule.6"),param1.exchange_limit_time);
         }
      }
      
      override public function get height() : Number
      {
         return 100;
      }
      
      override public function get width() : Number
      {
         return 160;
      }
   }
}

