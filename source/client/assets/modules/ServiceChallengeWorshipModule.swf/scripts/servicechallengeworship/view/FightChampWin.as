package servicechallengeworship.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import servicechallengeworship.util.FormationPersonSlotWorld;
   import servicechallengeworship.util.IconSlotWorld;
   import util.Globalization;
   
   public class FightChampWin extends PopUpWindow
   {
      
      public static const NAME:String = "FightChampWin";
      
      public var tabBar:TabPane;
      
      public var kunanInfoPane:FightFormationComp;
      
      public var npcChoose:*;
      
      public var refreshBtn:Button;
      
      public var freeRefrensh:Label;
      
      public var goldRefrensh:Label;
      
      public var formatArr:Object;
      
      public var myHeroInfo:Object;
      
      private var starter:IconSlotWorld;
      
      private var ender:IconSlotWorld;
      
      private var rightArea:Sprite;
      
      public function FightChampWin()
      {
         super(660,385);
         setTitleImageData(UIManager.getUISkin("lookChampTitle").bitmapData,-10);
         isLive = false;
         this.initUI();
         closeEffect = false;
         this.autoSwap = false;
      }
      
      private function initUI() : void
      {
         addChild(this.rightArea = new Sprite());
         this.rightArea.x = 1;
         this.rightArea.y = 40;
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 3;
         _loc1_.x = -2;
         this.rightArea.addChild(_loc1_);
         this.tabBar = new TabPane([Globalization.getString("peeknessFight.15")],0,66,20,198);
         this.tabBar.x = 15;
         this.tabBar.y = 20;
         this.rightArea.addChild(this.tabBar);
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.tabBarHandler);
         this.kunanInfoPane = new FightFormationComp();
         this.kunanInfoPane.y = 8;
         this.kunanInfoPane.x = 5;
         this.tabBar.addToTab(this.kunanInfoPane,0);
         this.tabBar.selectedIndex = 0;
      }
      
      private function tabBarHandler(param1:Event) : void
      {
         this.setHeroImg(this.formatArr);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function setTabEnable(param1:Boolean) : void
      {
         this.tabBar.setTabActive(1,param1);
      }
      
      public function openSwithEnum4() : void
      {
         this.tabBar.setTabVisible(1,true);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.tabBar.selectedIndex = 0;
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      public function setBossHeroFormationInfo(param1:Object, param2:String) : void
      {
         this.kunanInfoPane.setBossData(param1.arrHero,param1.fightForce,param1.curDay,param2,param1.leftChallengeTime);
      }
      
      public function setLeftHeroFormationInfo(param1:Object) : void
      {
         this.formatArr = param1;
         this.setHeroImg(param1);
      }
      
      private function getHeroInfo(param1:int) : Object
      {
         var _loc3_:* = undefined;
         var _loc2_:Object = {};
         for(_loc3_ in this.myHeroInfo)
         {
            if(this.myHeroInfo[_loc3_].hid == param1)
            {
               _loc2_ = this.myHeroInfo[_loc3_];
               break;
            }
         }
         return _loc2_;
      }
      
      private function setHeroImg(param1:Object) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc2_:Vector.<IconSlotWorld> = this.kunanInfoPane.heroes;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            IconSlotWorld(_loc2_[_loc3_]).clearInfo();
            _loc3_++;
         }
         for(_loc4_ in param1)
         {
            if(_loc4_ <= 8)
            {
               _loc5_ = int(param1[_loc4_]);
               if(_loc5_ == 0)
               {
                  IconSlotWorld(_loc2_[_loc4_]).clearInfo();
               }
               else
               {
                  IconSlotWorld(_loc2_[_loc4_]).clearInfo();
                  IconSlotWorld(_loc2_[_loc4_]).setState(FormationPersonSlotWorld.STATE_OPEN);
                  _loc6_ = false;
                  IconSlotWorld(_loc2_[_loc4_]).setItem(MainData.getInstance().groupData.getHeroDataByHeroID(_loc5_),_loc6_,_loc6_);
               }
            }
         }
      }
   }
}

