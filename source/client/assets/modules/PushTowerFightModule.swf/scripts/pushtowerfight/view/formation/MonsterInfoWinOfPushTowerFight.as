package pushtowerfight.view.formation
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   import game.drag.DragSourceTypeLib;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import pushtowerfight.mediator.MonsterInfoWinOfPushTowerFightMediator;
   import pushtowerfight.model.DataProxy;
   import util.Globalization;
   import util.openModule;
   
   public class MonsterInfoWinOfPushTowerFight extends PopUpWindow
   {
      
      public static const NAME:String = "MonsterInfoWinOfPushTowerFight";
      
      public var tabBar:TabPane;
      
      public var infoPane:MonsterInfoPaneOfTowerFight;
      
      public var formationPane:CopyFormationPaneOfTowerFight;
      
      public var raidersPane:RaidersPaneOfTowerFight;
      
      public var npcChoose:*;
      
      private var leftHeros:Vector.<IconSlotOfTowerFight>;
      
      public var refreshBtn:Button;
      
      public var freeRefrensh:Label;
      
      public var goldRefrensh:Label;
      
      private var starter:IconSlotOfTowerFight;
      
      private var ender:IconSlotOfTowerFight;
      
      private var rightArea:Sprite;
      
      public function MonsterInfoWinOfPushTowerFight()
      {
         var _loc3_:DisplayObject = null;
         var _loc1_:BitmapData = new BitmapData(3,3,true,16777215);
         var _loc2_:Rectangle = new Rectangle(1,1,1,1);
         super(840,460,new UISkin(_loc1_,_loc2_),true);
         addChild(_loc3_ = new UISkin(AssetManager.getImgData("tuituBg1"),new Rectangle(49,14,40,6)));
         (_loc3_ as UISkin).setSize(250,440);
         (_loc3_ as UISkin).x = 0;
         (_loc3_ as UISkin).y = 0;
         addChild(_loc3_ = UIManager.getUISkin("pane_bg"));
         (_loc3_ as UISkin).setSize(230,420);
         (_loc3_ as UISkin).x = 10;
         (_loc3_ as UISkin).y = 10;
         addChild(_loc3_ = UIManager.getUISkin("win_bg"));
         (_loc3_ as UISkin).setSize(640,463);
         (_loc3_ as UISkin).x = 250;
         (_loc3_ as UISkin).y = -23;
         this.addChild(this.closeBtn);
         this.closeBtn.x = 835;
         this.closeBtn.y = -23;
         isLive = false;
         this.initUI();
         closeEffect = false;
         this.autoSwap = false;
         AppFacade.instance.registerMediator(new MonsterInfoWinOfPushTowerFightMediator(MonsterInfoWinOfPushTowerFightMediator.NAME,this));
      }
      
      private function initUI() : void
      {
         var _loc1_:DisplayObject = null;
         addChild(this.rightArea = new Sprite());
         this.rightArea.x = 250;
         this.rightArea.y = 10;
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         _loc2_.width = 320;
         _loc2_.y = 3;
         _loc2_.x = -2;
         this.rightArea.addChild(_loc2_);
         this.tabBar = new TabPane([Globalization.getString("copy.72"),Globalization.getString("copy.73")],0,66,20,198);
         this.tabBar.x = 15;
         this.tabBar.y = 20;
         this.tabBar.setTabVisible(1,true);
         this.rightArea.addChild(this.tabBar);
         this.infoPane = new MonsterInfoPaneOfTowerFight();
         this.infoPane.y = 8;
         this.infoPane.x = 5;
         this.tabBar.addToTab(this.infoPane,0);
         this.raidersPane = new RaidersPaneOfTowerFight();
         this.raidersPane.y = 8;
         this.raidersPane.x = 5;
         this.tabBar.addToTab(this.raidersPane,1);
         this.tabBar.selectedIndex = 0;
         this.leftHeros = new Vector.<IconSlotOfTowerFight>();
         this.createLeftHeroSlot();
         addChild(_loc1_ = new Label(Globalization.getString("copy.8"),TextFormatLib.format_0xffb932_14px_verdana));
         _loc1_.x = 53;
         _loc1_.y = 300;
         addChild(this.refreshBtn = new Button(Globalization.getString("push.06"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("button_big")));
         this.refreshBtn.height = 22;
         this.refreshBtn.x = 85;
         this.refreshBtn.y = 330;
         addChild(this.freeRefrensh = new Label(Globalization.getString("push.04"),TextFormatLib.format_verdana_0xff0000_12px));
         this.freeRefrensh.x = 40;
         this.freeRefrensh.y = 370;
         addChild(this.goldRefrensh = new Label(Globalization.getString("push.05"),TextFormatLib.format_verdana_0xff0000_12px));
         this.goldRefrensh.x = 40;
         this.goldRefrensh.y = 400;
         this.infoPane.monsterInfoMC.addEventListener("IconSlotOfTowerFight_Drop",this.dropHandler);
         this.addEventListener("IconSlotOfTowerFight_Drop",this.dropHandler);
      }
      
      private function createLeftHeroSlot() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:IconSlotOfTowerFight = null;
         var _loc2_:int = 1;
         var _loc3_:int = 0;
         while(_loc3_ < 4)
         {
            _loc4_ = 0;
            while(_loc4_ < 4)
            {
               addChild(_loc1_ = UIManager.getUISkin("formation_bg"));
               _loc1_.x = 25 + _loc4_ * 51;
               _loc1_.y = 40 + 5 + _loc3_ * 51;
               (_loc1_ as UISkin).setSize(56,56);
               _loc5_ = new IconSlotOfTowerFight(DragSourceTypeLib.FORMATION_HERO_LAYOUT);
               _loc5_.name = "leftHero_" + _loc2_;
               _loc5_.x = _loc1_.x + 3;
               _loc5_.y = _loc1_.y + 3;
               _loc5_.addEventListener(MouseEvent.CLICK,this.onHeroClick);
               _loc5_.setState(FormationPersonSlotOfTowerFight.STATE_OPEN);
               _loc5_.leftHero = true;
               addChild(_loc5_);
               this.leftHeros.push(_loc5_);
               _loc2_++;
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      protected function onHeroClick(param1:MouseEvent) : void
      {
         var _loc2_:IconSlotOfTowerFight = param1.currentTarget as IconSlotOfTowerFight;
         if(!_loc2_.hasHero)
         {
            return;
         }
         openModule(ModuleName.MODULE_PUSHCOPY_BOSS_INFO,true,_loc2_.heroData.htid);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(MonsterInfoWinOfPushTowerFightMediator.NAME);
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
         this.infoPane.clearWinNoticeMC();
         super.close();
      }
      
      public function setHeroFormationInfo(param1:Array) : void
      {
         this.setHeroImg(param1);
      }
      
      public function setLeftHeroFormationInfo(param1:Array) : void
      {
         this.setHeroImg(param1,true);
      }
      
      private function setHeroImg(param1:Array, param2:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:HeroData = null;
         var _loc8_:Object = null;
         var _loc3_:Vector.<IconSlotOfTowerFight> = !param2 ? this.infoPane.monsterInfoMC.heroes : this.leftHeros;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = int(param1[_loc4_]);
            IconSlotOfTowerFight(_loc3_[_loc4_]).leftHero = param2;
            if(_loc5_ != 0)
            {
               IconSlotOfTowerFight(_loc3_[_loc4_]).clearInfo();
               _loc3_[_loc4_].buttonMode = true;
               IconSlotOfTowerFight(_loc3_[_loc4_]).setState(FormationPersonSlotOfTowerFight.STATE_OPEN);
               _loc6_ = true;
               _loc8_ = {};
               _loc8_.htid = _loc5_;
               _loc8_.hid = _loc5_;
               _loc7_ = new HeroData(_loc8_);
               _loc7_.name = HeroDataUtil.indexHeroNameBytid(_loc5_);
               _loc7_.level = HeroDataUtil.indexHeroLevel(_loc5_);
               IconSlotOfTowerFight(_loc3_[_loc4_]).setItem(_loc7_,_loc6_,_loc6_);
               IconSlotOfTowerFight(_loc3_[_loc4_]).addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
               IconSlotOfTowerFight(_loc3_[_loc4_]).addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
               IconSlotOfTowerFight(_loc3_[_loc4_]).addEventListener("updateHeroFormation",this.updateHeroHandler);
            }
            _loc4_++;
         }
         this.starter = null;
         this.ender = null;
         this.refreshSelected(false);
      }
      
      protected function dropHandler(param1:Event) : void
      {
         var startData:HeroData;
         var endData:HeroData;
         var proxy:DataProxy = null;
         var xml:XML = null;
         var arr:Array = null;
         var count:int = 0;
         var current1:int = 0;
         var desId:int = 0;
         var i:uint = 0;
         var current:IconSlotOfTowerFight = null;
         var event:Event = param1;
         if(this.starter == null)
         {
            return;
         }
         this.ender = event.target as IconSlotOfTowerFight;
         if(this.ender == null)
         {
            return;
         }
         if(this.starter.leftHero && this.ender.leftHero)
         {
            this.refreshSelected();
            return;
         }
         if(!this.starter.leftHero && this.ender.leftHero)
         {
            this.starter.clearInfo();
            this.starter.setState(FormationPersonSlotOfTowerFight.STATE_OPEN);
            this.refreshSelected();
            return;
         }
         startData = this.starter.hasHero ? this.starter.heroData : null;
         endData = this.ender.hasHero ? this.ender.heroData : null;
         if(this.starter.leftHero && !this.ender.leftHero)
         {
            proxy = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
            xml = XmlManager.tuitu_army.elements().(@armyId == proxy.dataVO.armyIDPlaying)[0];
            arr = this.infoPane.createCurrentFormation();
            count = 0;
            for each(current1 in arr)
            {
               if(current1 != 0)
               {
                  count++;
               }
            }
            if(count >= int(xml.@joinNumber) && !this.ender.hasHero)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("push.08"),int(xml.@joinNumber)),
                  "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
               });
               return;
            }
            desId = int(this.starter.heroData.htid);
            this.starter = null;
            i = 0;
            while(i < this.infoPane.heroes.length)
            {
               current = this.infoPane.heroes[i];
               if(current.hasHero && current.heroData.htid == desId)
               {
                  this.starter = current;
                  break;
               }
               i++;
            }
         }
         if(this.starter)
         {
            this.starter.clearInfo();
            this.starter.removeEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.starter.removeEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.starter.removeEventListener("updateHeroFormation",this.updateHeroHandler);
         }
         if(Boolean(this.starter) && Boolean(endData))
         {
            this.starter.setItem(endData,true,true);
            this.starter.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.starter.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.starter.addEventListener("updateHeroFormation",this.updateHeroHandler);
         }
         if(this.ender)
         {
            this.ender.clearInfo();
            this.ender.removeEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.ender.removeEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.ender.removeEventListener("updateHeroFormation",this.updateHeroHandler);
         }
         if(Boolean(this.ender) && Boolean(startData))
         {
            this.ender.setItem(startData,true,true);
            this.ender.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.ender.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.ender.addEventListener("updateHeroFormation",this.updateHeroHandler);
         }
         this.starter = null;
         this.ender = null;
         this.refreshSelected();
      }
      
      private function refreshSelected(param1:Boolean = true) : void
      {
         var _loc4_:IconSlotOfTowerFight = null;
         var _loc2_:Dictionary = new Dictionary();
         var _loc3_:uint = 0;
         while(_loc3_ < this.infoPane.heroes.length)
         {
            if((this.infoPane.heroes[_loc3_] as IconSlotOfTowerFight).hasHero)
            {
               _loc2_[(this.infoPane.heroes[_loc3_] as IconSlotOfTowerFight).heroData.htid] = true;
            }
            _loc3_++;
         }
         for each(_loc4_ in this.leftHeros)
         {
            if(_loc4_.hasHero && Boolean(_loc2_[_loc4_.heroData.htid]))
            {
               _loc4_.showSelected(true);
            }
            else
            {
               _loc4_.showSelected(false);
            }
         }
         if(!param1)
         {
            return;
         }
         var _loc5_:DataProxy = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
         var _loc6_:Array = this.infoPane.createCurrentFormation();
         _loc5_.dataVO.saveFormation = _loc6_;
      }
      
      private function updateHeroHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.infoPane.heroes.indexOf(param1.currentTarget);
         var _loc3_:int = param1.data.split("_")[1] - 1;
         dispatchEvent(new DataEvent("updateHeroFormation",false,false,_loc3_ + "_" + _loc2_));
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.infoPane.heroes.length)
         {
            this.infoPane.heroes[_loc2_].setStopDraging();
            _loc2_++;
         }
         var _loc3_:uint = 0;
         while(_loc3_ < this.infoPane.heroes.length)
         {
            this.leftHeros[_loc3_].setDraging();
            _loc3_++;
         }
      }
      
      private function startDragHandler(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.starter = param1.currentTarget as IconSlotOfTowerFight;
         if(this.starter.leftHero)
         {
            _loc4_ = 0;
            _loc5_ = 0;
            while(_loc5_ < this.infoPane.heroes.length)
            {
               if((this.infoPane.heroes[_loc5_] as IconSlotOfTowerFight).hasHero)
               {
                  _loc4_++;
               }
               _loc5_++;
            }
         }
         var _loc2_:uint = 0;
         while(_loc2_ < this.infoPane.heroes.length)
         {
            this.leftHeros[_loc2_].setDraging();
            _loc2_++;
         }
         var _loc3_:uint = 0;
         while(_loc3_ < this.infoPane.heroes.length)
         {
            this.infoPane.heroes[_loc3_].setDraging();
            _loc3_++;
         }
      }
      
      public function clearRightHeroes() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.infoPane.heroes.length)
         {
            (this.infoPane.heroes[_loc1_] as IconSlotOfTowerFight).clearInfo();
            _loc1_++;
         }
      }
   }
}

