package GatherWord.view
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class GatherWordItem extends UISprite
   {
      
      public static const CONVERT_ITEM:String = "CONVERT_ITEM";
      
      public var box:UIBox;
      
      public var armItem:Slot;
      
      public var convertBtn:Button;
      
      public var convertAllBtn:Button;
      
      public var id:int;
      
      private var mc:MovieClip;
      
      private var mc1:MovieClip;
      
      private var isBright:Boolean;
      
      private var isAllBright:Boolean;
      
      public function GatherWordItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc1_.x = 10;
         _loc1_.y = 10;
         _loc1_.setSize(422,68);
         this.addChild(_loc1_);
         this.box = new UIBox();
         this.box.x = 18;
         this.box.y = 15;
         this.box.lineMaxChildrenNumber = 4;
         this.box.rowMaxChildrenNumber = 1;
         this.box.lineSpace = 10;
         this.addChild(this.box);
         var _loc2_:UISkin = UIManager.getUISkin("arrow_left2");
         _loc2_.x = 230;
         _loc2_.y = 28;
         this.addChild(_loc2_);
         this.armItem = new Slot();
         this.armItem.x = 272;
         this.armItem.y = 16;
         this.addChild(this.armItem);
         this.convertBtn = new Button(Globalization.getString("GatherWordTxt.5"),TextFormatLib.format_0xffb932_12px_verdana,90,UIManager.getMultiUISkin("btn_normal"));
         this.convertBtn.x = 332;
         this.convertBtn.y = 13;
         this.addChild(this.convertBtn);
         this.convertBtn.addEventListener(MouseEvent.CLICK,this.convertHandler);
         this.convertAllBtn = new Button(Globalization.getString("GatherWordTxt.6"),TextFormatLib.format_0xffb932_12px_verdana,90,UIManager.getMultiUISkin("btn_normal"));
         this.convertAllBtn.x = 332;
         this.convertAllBtn.y = 45;
         this.addChild(this.convertAllBtn);
         this.convertAllBtn.addEventListener(MouseEvent.CLICK,this.convertAllHandler);
      }
      
      private function convertAllHandler(param1:MouseEvent) : void
      {
         if(this.isAllBright)
         {
            dispatchEvent(new DataEvent(CONVERT_ITEM,false,false,this.id + "_" + 1));
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("GatherWordTxt.7"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function convertHandler(param1:MouseEvent) : void
      {
         if(this.isBright)
         {
            dispatchEvent(new DataEvent(CONVERT_ITEM,false,false,this.id + "_" + 0));
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("GatherWordTxt.7"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      public function setData(param1:XML) : void
      {
         var _loc2_:WordItem = null;
         var _loc3_:Array = null;
         while(this.box.numChildren > 0)
         {
            this.box.removeChildAt(0);
         }
         this.id = int(param1.@Id);
         var _loc4_:Array = String(param1.@Need_item).split(",");
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = new WordItem();
            _loc3_ = String(_loc4_[_loc5_]).split("|");
            _loc2_.setData(_loc3_);
            this.box.addChild(_loc2_);
            _loc5_++;
         }
         var _loc6_:Array = String(param1.@Reward_item).split("|");
         var _loc7_:SlotTemplete = new SlotTemplete();
         _loc7_.tempID = _loc6_[0];
         _loc7_.num = _loc6_[1];
         this.armItem.setItem(_loc7_,false,false,false,false);
         this.decideBtn(param1);
      }
      
      public function decideBtn(param1:XML) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = String(param1.@Need_item).split(",");
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = String(_loc6_[_loc7_]).split("|");
            _loc3_ = int(MainData.getInstance().bagData.userBag.numItems(int(_loc2_[0])));
            if(_loc3_ < int(_loc2_[1]))
            {
               this.isBright = false;
               break;
            }
            this.isBright = true;
            _loc7_++;
         }
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc4_ = String(_loc6_[_loc8_]).split("|");
            _loc5_ = int(MainData.getInstance().bagData.userBag.numItems(int(_loc4_[0])));
            if(_loc5_ / int(_loc4_[1]) < 1)
            {
               this.isAllBright = false;
               break;
            }
            this.isAllBright = true;
            _loc8_++;
         }
      }
   }
}

