package Sweepstakes.view
{
   import flash.events.DataEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SweepGameOne extends UISprite
   {
      
      public static const SWEEPGAMEHANDLER:String = "SWEEPGAMEHANDLER";
      
      public var sp:UISprite;
      
      public var textIndex:Label;
      
      public var test:int;
      
      public function SweepGameOne()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("ownGrain");
         _loc1_.x = 90;
         _loc1_.y = 48;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("anotherGrain");
         _loc2_.x = 180;
         _loc2_.y = 48;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("winItemStake");
         _loc3_.x = 270;
         _loc3_.y = 48;
         this.addChild(_loc3_);
         this.sp = new UISprite();
         this.addChild(this.sp);
         var _loc4_:UISkin = UIManager.getUISkin("train_bg");
         _loc4_.setSize(330,55);
         _loc4_.x = 20;
         _loc4_.y = 344;
         this.addChild(_loc4_);
         this.textIndex = new Label("",TextFormatLib.format_0xe5dc74_13px,[FilterLib.glow_0x272727]);
         this.textIndex.width = 300;
         this.textIndex.wordWrap = true;
         this.textIndex.multiline = true;
         this.textIndex.x = 39;
         this.textIndex.y = 355;
         this.addChild(this.textIndex);
      }
      
      public function getData(param1:Array, param2:int, param3:String = "", param4:String = "") : void
      {
         var i:int;
         var xml:XML;
         var item:GameOneItem = null;
         var arr:Array = param1;
         var index:int = param2;
         var bigName:String = param3;
         var littleName:String = param4;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         i = 0;
         while(i < arr.length)
         {
            item = new GameOneItem();
            item.x = 30;
            item.y = 64 * i + 20;
            item.name = "comp" + i;
            if(item.name == bigName)
            {
               item.setData(arr[i],String(i + 1),littleName);
            }
            else
            {
               item.setData(arr[i],String(i + 1));
            }
            item.addEventListener(GameOneItem.SWEEPOWNSTAKE,this.itemHandler);
            this.sp.addChild(item);
            i++;
         }
         xml = XmlManager.getXml("guaguale").elements().(@id == index)[0];
         this.textIndex.htmlText = xml.@A_rule;
      }
      
      private function itemHandler(param1:DataEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REMEMBER_CLICK_CARD_NAME,param1.currentTarget.name);
         dispatchEvent(new DataEvent(SWEEPGAMEHANDLER,false,false,param1.data));
      }
   }
}

