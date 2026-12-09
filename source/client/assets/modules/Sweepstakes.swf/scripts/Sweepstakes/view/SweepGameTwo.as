package Sweepstakes.view
{
   import flash.events.DataEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SweepGameTwo extends UISprite
   {
      
      public var oneNum:Label;
      
      public var twoNum:Label;
      
      public var sp:UISprite;
      
      public var box:UIBox;
      
      public var textIndex:Label;
      
      public function SweepGameTwo()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("winnerNumSrake");
         _loc1_.x = 62;
         _loc1_.y = 45;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("ownGrain");
         _loc2_.x = 10;
         _loc2_.y = 90;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("winItemStake");
         _loc3_.x = 10;
         _loc3_.y = 152;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_line");
         _loc4_.width = 335;
         _loc4_.x = 10;
         _loc4_.y = 207;
         this.addChild(_loc4_);
         this.box = new UIBox();
         this.box.lineMaxChildrenNumber = 3;
         this.box.rowMaxChildrenNumber = 2;
         this.box.lineSpace = 15;
         this.box.rowSpace = 15;
         this.box.x = 85;
         this.box.y = 70;
         this.addChild(this.box);
         var _loc5_:UISkin = UIManager.getUISkin("ownGrain");
         _loc5_.x = 10;
         _loc5_.y = 228;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("winItemStake");
         _loc6_.x = 10;
         _loc6_.y = 286;
         this.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("train_bg");
         _loc7_.setSize(330,55);
         _loc7_.x = 20;
         _loc7_.y = 344;
         this.addChild(_loc7_);
         this.textIndex = new Label("",TextFormatLib.format_0xe5dc74_13px,[FilterLib.glow_0x272727]);
         this.textIndex.width = 300;
         this.textIndex.wordWrap = true;
         this.textIndex.multiline = true;
         this.textIndex.x = 39;
         this.textIndex.y = 355;
         this.addChild(this.textIndex);
         this.sp = new UISprite();
         this.addChild(this.sp);
      }
      
      public function setData(param1:Object, param2:int, param3:String = "", param4:String = "") : void
      {
         var arr:Array;
         var i:int;
         var xml:XML;
         var item:GameTwoItem = null;
         var data:Object = param1;
         var index:int = param2;
         var bigName:String = param3;
         var littleName:String = param4;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         this.setNum(data.lucky[0],0);
         this.setNum(data.lucky[1],1);
         while(this.box.numChildren > 0)
         {
            this.box.removeChildAt(0);
         }
         arr = data.card;
         i = 0;
         while(i < arr.length)
         {
            item = new GameTwoItem();
            item.buttonMode = true;
            item.name = "comp" + i;
            if(item.name == bigName)
            {
               item.setData(arr[i],i,littleName);
            }
            else
            {
               item.setData(arr[i],i);
            }
            item.addEventListener(GameTwoItem.GAMETWOITEMNO,this.itemBigHandler);
            this.box.addChild(item);
            i++;
         }
         xml = XmlManager.getXml("guaguale").elements().(@id == index)[0];
         this.textIndex.htmlText = xml.@B_rule;
      }
      
      public function setNum(param1:int, param2:int = 0) : void
      {
         var _loc3_:String = "Num" + int(param1 / 10);
         var _loc4_:UISkin = UIManager.getUISkin(_loc3_);
         if(param2 == 0)
         {
            _loc4_.x = 172;
         }
         else
         {
            _loc4_.x = 262;
         }
         _loc4_.y = 54;
         this.sp.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("Num" + int(param1 % 10));
         if(param2 == 0)
         {
            _loc5_.x = 187;
         }
         else
         {
            _loc5_.x = 277;
         }
         _loc5_.y = 54;
         this.sp.addChild(_loc5_);
      }
      
      private function itemBigHandler(param1:DataEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REMEMBER_CLICK_CARD_NAME,param1.currentTarget.name);
         dispatchEvent(new DataEvent(GameTwoItem.GAMETWOITEMNO,false,false,param1.data));
      }
   }
}

