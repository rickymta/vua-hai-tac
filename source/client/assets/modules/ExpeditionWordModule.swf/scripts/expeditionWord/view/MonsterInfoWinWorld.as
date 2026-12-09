package expeditionWord.view
{
   import expeditionWord.mediator.MonsterInfoWinWorldMediator;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class MonsterInfoWinWorld extends PopUpWindow
   {
      
      public static const NAME:String = "MonsterInfoWinOfPushTowerFight";
      
      public var tabBar:TabPane;
      
      public var putonginfoPane:MonsterInfoWorldFight;
      
      public var jiandanInfoPane:MonsterInfoWorldFight;
      
      public var kunanInfoPane:MonsterInfoWorldFight;
      
      public var npcChoose:*;
      
      public var refreshBtn:Button;
      
      public var freeRefrensh:Label;
      
      public var goldRefrensh:Label;
      
      public var formatArr:Object;
      
      public var myHeroInfo:Object;
      
      private var starter:IconSlotWorld;
      
      private var ender:IconSlotWorld;
      
      private var rightArea:Sprite;
      
      public function MonsterInfoWinWorld()
      {
         super(660,474,UIManager.getUISkin("expeditionWin"));
         isLive = false;
         this.initUI();
         closeEffect = false;
         this.autoSwap = false;
         AppFacade.instance.registerMediator(new MonsterInfoWinWorldMediator(this));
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
         this.tabBar = new TabPane([Globalization.getString("expeditionWorld.46"),Globalization.getString("expeditionWorld.47"),Globalization.getString("expeditionWorld.48")],0,66,20,198);
         this.tabBar.x = 15;
         this.tabBar.y = 20;
         this.tabBar.setTabVisible(1,true);
         this.rightArea.addChild(this.tabBar);
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.tabBarHandler);
         this.kunanInfoPane = new MonsterInfoWorldFight();
         this.kunanInfoPane.y = 8;
         this.kunanInfoPane.x = 5;
         this.tabBar.addToTab(this.kunanInfoPane,0);
         this.putonginfoPane = new MonsterInfoWorldFight();
         this.putonginfoPane.y = 8;
         this.putonginfoPane.x = 5;
         this.tabBar.addToTab(this.putonginfoPane,1);
         this.jiandanInfoPane = new MonsterInfoWorldFight();
         this.jiandanInfoPane.y = 8;
         this.jiandanInfoPane.x = 5;
         this.tabBar.addToTab(this.jiandanInfoPane,2);
         this.tabBar.selectedIndex = 0;
      }
      
      private function tabBarHandler(param1:Event) : void
      {
         this.setHeroImg(this.formatArr);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(MonsterInfoWinWorldMediator.NAME);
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
      
      public function setBossHeroFormationInfo(param1:Array, param2:Array, param3:Array, param4:int, param5:int, param6:int) : void
      {
         this.kunanInfoPane.setBossData(param1[2],param2[2],param3[2],param4,param5,param6,2);
         this.putonginfoPane.setBossData(param1[1],param2[1],param3[1],param4,param5,param6,1);
         this.jiandanInfoPane.setBossData(param1[0],param2[0],param3[0],param4,param5,param6,0);
      }
      
      public function setLeftHeroFormationInfo(param1:Object, param2:Object) : void
      {
         this.formatArr = param1;
         this.myHeroInfo = param2;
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
         var _loc3_:* = undefined;
         var _loc4_:Vector.<IconSlotWorld> = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Boolean = false;
         if(this.tabBar.selectedIndex == 0)
         {
            _loc4_ = this.kunanInfoPane.heroes;
         }
         else if(this.tabBar.selectedIndex == 1)
         {
            _loc4_ = this.putonginfoPane.heroes;
         }
         else
         {
            _loc4_ = this.jiandanInfoPane.heroes;
         }
         var _loc2_:int = 0;
         while(_loc2_ < _loc4_.length)
         {
            IconSlotWorld(_loc4_[_loc2_]).clearInfo();
            _loc2_++;
         }
         for(_loc3_ in param1)
         {
            if(_loc3_ <= 8)
            {
               _loc5_ = int(param1[_loc3_]);
               _loc6_ = this.getHeroInfo(_loc5_);
               if(_loc5_ == 0)
               {
                  IconSlotWorld(_loc4_[_loc3_]).clearInfo();
               }
               else
               {
                  IconSlotWorld(_loc4_[_loc3_]).clearInfo();
                  IconSlotWorld(_loc4_[_loc3_]).setState(FormationPersonSlotWorld.STATE_OPEN);
                  _loc7_ = true;
                  IconSlotWorld(_loc4_[_loc3_]).setItem(MainData.getInstance().groupData.getHeroDataByHeroID(_loc5_),_loc7_,_loc7_);
                  IconSlotWorld(_loc4_[_loc3_]).setDear(_loc6_.currHp > 0);
               }
            }
         }
      }
   }
}

