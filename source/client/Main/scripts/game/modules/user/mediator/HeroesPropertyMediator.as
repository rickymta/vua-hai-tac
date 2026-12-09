package game.modules.user.mediator
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDetailData;
   import game.data.tech.TechData;
   import game.manager.UIManager;
   import game.modules.battle.BattleConst;
   import game.modules.user.model.FightingCapacityChangeADT;
   import game.modules.user.model.RequestInheritPreciouseADT;
   import game.modules.user.model.ShowPropertiesChangeData;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import org.puremvc.as3.interfaces.INotification;
   import util.DisplayHelper;
   
   public class HeroesPropertyMediator extends PirateMediator
   {
      
      public static const NAME:String = "HeroesPropertyMediator";
      
      public var tweenArray:Object = {};
      
      public var fightingCapacityOldValue:uint;
      
      private var _tweenIndexKey:uint;
      
      private const ANIMATION_MAX_NUM:uint = 4;
      
      private const ANIMATION_BASE_DURITION:uint = 1;
      
      private const ANIMATION_UP_DURITION:Number = 0.1;
      
      private var hasBeenReleaseFightForce:Boolean = true;
      
      public function HeroesPropertyMediator()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         if(MainData.getInstance().techData.available)
         {
            this.checkDataAvialable(this.onDataComplete);
         }
         else
         {
            MainData.getInstance().techData.addEventListener(BindableData.AVAILABLE,this.onDataAvailavble);
         }
      }
      
      protected function onDataAvailavble(param1:Event) : void
      {
         MainData.getInstance().techData.removeEventListener(BindableData.AVAILABLE,this.onDataAvailavble);
         this.checkDataAvialable(this.onDataComplete);
      }
      
      private function onDataComplete() : void
      {
         if(MainData.getInstance().techData)
         {
            MainData.getInstance().techData.addEventListener(TechData.event,this.onTecDataChange);
         }
      }
      
      protected function onTecDataChange(param1:Event) : void
      {
         MainData.getInstance().groupData.reCaculateAllHeroData();
         this.generateFightValueChangeAnimation();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().techData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_DETAILINFO,NoticeConst.SC_PET_STATECHANGE,NoticeConst.FRESH_HERO_FORMATION_UPDATE,NoticeConst.SC_USE_FORMATION,NoticeConst.SC_FORMATION_INCREASELV,NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS,NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS,HeroPreciousPannelMediator.HeroPreciousLevelUp,NoticeConst.HERO_LEVEL_CHANGE,NoticeConst.REFRESH_AFFIRM_FRESHEROINFO,NoticeConst.SC_SHIFT_POTENTIALITYTRANSFER,NoticeConst.PRECIOUSE_INHERIT_SUCCESS,NoticeConst.SC_ASTROLABE_UPGRADE_MAIN,NoticeConst.SC_ASTROLABE_UPGRADE_DOWER,NoticeConst.SC_ASTROLABE_MOUNT,NoticeConst.SC_ASTROLABE_DEMOUNT,NoticeConst.GEM_ENCHASE,NoticeConst.GEM_CHANGE,NoticeConst.SC_STRENGTH_REFRESH_POWER,NoticeConst.SC_PET_COMMITREFRESH,NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO,NoticeConst.SC_TITLEINFO_FRESH,NoticeConst.SC_FRUIT_OPERATE,NoticeConst.SC_EMOYINZIFRUIT_OPERATE,NoticeConst.REFRESH_HERO_POWER,NoticeConst.UPDATA_FASHIONROOM_FORCE,NoticeConst.SC_FORMATION_SMITH_REPLACE
         ,NoticeConst.FORMATION_FRESH_FIGHT,NoticeConst.PET_ROOM_FORCE_UPDATA,NoticeConst.SC_PET_NATURESKILL_UP,NoticeConst.FRESH_HERO_PROPERTY,NoticeConst.SC_EQUIPPET_CHANGEFIGHT,NoticeConst.SC_UPDATE_PETINFO,NoticeConst.SC_PETDEPUT_NATURESKILL_UP,NoticeConst.SC_COMMITREFRESH,NoticeConst.SC_LIGHTEN_SEASTAR_FIGHT,NoticeConst.CS_FRESH__PROPERTY,NoticeConst.REFRESH_ALL_HERO_PROPERTY,NoticeConst.CS_COPETCHANGEFIGHT,NoticeConst.CS_RIDE_DECORATION_PROPERTY,NoticeConst.UNION_SKILL_REFRESH_FIGHTVALUE,NoticeConst.ROLE_MANLY_REFRESH_FIGHT,NoticeConst.ELEMENT_FUSE_CHANGE,NoticeConst.REFRESH_SPIRITBOOK_FIGHT,NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP,NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP,NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP,NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:HeroDetailData = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:uint = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc17_:int = 0;
         var _loc18_:ShowPropertiesChangeData = null;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:ShowPropertiesChangeData = null;
         var _loc22_:HeroPropertyOfFriendsPanelMediator = null;
         var _loc23_:RequestInheritPreciouseADT = null;
         var _loc24_:int = 0;
         var _loc25_:int = 0;
         var _loc26_:HeroDetailData = null;
         switch(param1.getName())
         {
            case NoticeConst.FRESH_HERO_PROPERTY:
               _loc6_ = param1.getBody() as Array;
               if(!_loc6_)
               {
                  MainData.getInstance().groupData.reCaculateAllHeroData();
                  this.generateFightValueChangeAnimation();
                  break;
               }
               _loc7_ = int(_loc6_.length);
               _loc17_ = 0;
               while(_loc17_ < _loc7_)
               {
                  _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc6_[_loc17_]);
                  if(_loc2_)
                  {
                     _loc2_.saveHeroPropertyHistory();
                     _loc2_.refreshData();
                  }
                  _loc17_++;
               }
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.GEM_CHANGE:
            case NoticeConst.SC_STRENGTH_REFRESH_POWER:
            case NoticeConst.REFRESH_AFFIRM_FRESHEROINFO:
            case NoticeConst.ELEMENT_FUSE_CHANGE:
               _loc3_ = param1.getBody() as uint;
               _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
               if(_loc2_)
               {
                  _loc2_.saveHeroPropertyHistory();
                  _loc2_.refreshData();
                  _loc18_ = new ShowPropertiesChangeData();
                  _loc18_.changeList = _loc2_.getPropertyChangeString();
                  _loc18_.positionType = ShowPropertiesChangeData.TYPE_GEM;
                  sendNotification(NoticeConst.HERO_SHOW_EQUIP_ITEM_PROPERTY_CHANGE_ANIMATION,_loc18_);
               }
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.REFRESH_HERO_POWER:
               _loc6_ = param1.getBody() as Array;
               _loc8_ = int(_loc6_.length);
               _loc19_ = 0;
               while(_loc19_ < _loc8_)
               {
                  _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc6_[_loc19_]);
                  if(_loc2_)
                  {
                     _loc2_.saveHeroPropertyHistory();
                     _loc2_.refreshData();
                  }
                  _loc19_++;
               }
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.SC_SHIFT_POTENTIALITYTRANSFER:
            case NoticeConst.SC_TITLEINFO_FRESH:
            case NoticeConst.UPDATA_FASHIONROOM_FORCE:
            case NoticeConst.UNION_SKILL_REFRESH_FIGHTVALUE:
               MainData.getInstance().groupData.reCaculateAllHeroData();
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.SC_PET_DETAILINFO:
            case NoticeConst.SC_PET_NATURESKILL_UP:
               if(int(param1.getBody()) != MainData.getInstance().petGroupData.cur_pet)
               {
                  return;
               }
            case NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO:
            case NoticeConst.SC_PET_STATECHANGE:
            case NoticeConst.SC_PET_COMMITREFRESH:
            case NoticeConst.SC_COMMITREFRESH:
            case NoticeConst.PET_ROOM_FORCE_UPDATA:
            case NoticeConst.CS_COPETCHANGEFIGHT:
            case NoticeConst.SC_FORMATION_SMITH_REPLACE:
            case NoticeConst.FORMATION_FRESH_FIGHT:
            case NoticeConst.CS_FRESH__PROPERTY:
            case NoticeConst.CS_RIDE_DECORATION_PROPERTY:
            case NoticeConst.REFRESH_SPIRITBOOK_FIGHT:
               MainData.getInstance().groupData.refreshOnFormation();
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.SC_UPDATE_PETINFO:
            case NoticeConst.SC_PETDEPUT_NATURESKILL_UP:
               if(int(param1.getBody()) != MainData.getInstance().petDeputyData.cur_pet)
               {
                  return;
               }
               MainData.getInstance().groupData.refreshOnFormation();
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.FRESH_HERO_FORMATION_UPDATE:
               if(param1.getBody())
               {
                  _loc2_ = MainData.getInstance().groupData.indexHeroByid(int(param1.getBody()));
                  _loc2_.refreshData();
               }
            case NoticeConst.SC_FORMATION_INCREASELV:
               _loc9_ = MainData.getInstance().userData.cur_formation;
               _loc10_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc9_).heroList;
               _loc11_ = int(_loc10_.length);
               _loc20_ = 0;
               while(_loc20_ < _loc11_)
               {
                  _loc3_ = uint(_loc10_[_loc20_]);
                  if(_loc3_ != 0)
                  {
                     _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
                     _loc2_.refreshData();
                  }
                  _loc20_++;
               }
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.SC_FRUIT_OPERATE:
            case NoticeConst.SC_EMOYINZIFRUIT_OPERATE:
            case NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS:
               _loc2_ = param1.getBody() as HeroDetailData;
               _loc3_ = uint(_loc2_.hid);
               if(_loc2_)
               {
                  _loc2_.saveHeroPropertyHistory();
                  _loc2_.refreshData();
                  _loc21_ = new ShowPropertiesChangeData();
                  _loc21_.changeList = _loc2_.getPropertyChangeString();
                  _loc21_.positionType = ShowPropertiesChangeData.TYPE_HERO_EQUIP;
                  sendNotification(NoticeConst.HERO_SHOW_EQUIP_ITEM_PROPERTY_CHANGE_ANIMATION,_loc21_);
                  this.generateFightValueChangeAnimation();
                  this.sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,true);
               }
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_MAIN:
            case NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS:
               MainData.getInstance().groupData.reCaculateAllHeroData();
               this.generateFightValueChangeAnimation();
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,true);
               break;
            case NoticeConst.HERO_LEVEL_CHANGE:
            case NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS:
               _loc22_ = HeroPropertyOfFriendsPanelMediator(facade.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME));
               _loc5_ = _loc22_ ? _loc22_.currentHeroid : 0;
               _loc3_ = param1.getBody() as uint;
               _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
               if(_loc2_)
               {
                  _loc2_.refreshData();
                  this.generateFightValueChangeAnimation();
                  if(_loc3_ == _loc5_)
                  {
                     this.sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,_loc3_);
                  }
               }
               break;
            case HeroPreciousPannelMediator.HeroPreciousLevelUp:
               _loc3_ = param1.getBody() as uint;
               _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
               if(_loc2_)
               {
                  _loc2_.refreshData();
                  this.generateFightValueChangeAnimation();
               }
               break;
            case NoticeConst.PRECIOUSE_INHERIT_SUCCESS:
               _loc23_ = param1.getBody() as RequestInheritPreciouseADT;
               if(_loc23_)
               {
                  MainData.getInstance().groupData.refreshHeroDataByIDList(_loc23_.getHeroesList());
               }
               else
               {
                  MainData.getInstance().groupData.reCaculateAllHeroData();
               }
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_DOWER:
               _loc4_ = MainData.getInstance().astrolabeData.currentTrayId;
               if(_loc4_ == int(param1.getBody().currentId))
               {
                  MainData.getInstance().groupData.roleModle.refreshData();
                  this.generateFightValueChangeAnimation();
               }
               break;
            case NoticeConst.SC_ASTROLABE_MOUNT:
            case NoticeConst.SC_ASTROLABE_DEMOUNT:
            case NoticeConst.SC_LIGHTEN_SEASTAR_FIGHT:
            case NoticeConst.ROLE_MANLY_REFRESH_FIGHT:
               MainData.getInstance().groupData.roleModle.refreshData();
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.SC_USE_FORMATION:
               _loc12_ = param1.getBody() as Array;
               _loc13_ = int(_loc12_.length);
               _loc24_ = 0;
               while(_loc24_ < _loc13_)
               {
                  _loc3_ = uint(_loc12_[_loc24_]);
                  if(_loc3_ != 0)
                  {
                     _loc2_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
                     _loc2_.refreshData();
                  }
                  _loc24_++;
               }
               this.generateFightValueChangeAnimation();
               break;
            case NoticeConst.REFRESH_ALL_HERO_PROPERTY:
               _loc14_ = MainData.getInstance().groupData.list;
               _loc15_ = int(_loc14_.length);
               _loc25_ = 0;
               while(_loc25_ < _loc15_)
               {
                  _loc26_ = _loc14_[_loc25_];
                  if(_loc26_.isNeedUpdate)
                  {
                     _loc26_.refreshData();
                  }
                  _loc25_++;
               }
               break;
            case NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP:
            case NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP:
            case NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP:
            case NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE:
               _loc16_ = String(param1.getBody());
               if(MainData.getInstance().spiritGroupData.curPet == null)
               {
                  if(this.hasBeenReleaseFightForce)
                  {
                     MainData.getInstance().groupData.refreshOnFormation();
                     this.generateFightValueChangeAnimation();
                  }
                  this.hasBeenReleaseFightForce = false;
                  return;
               }
               if(_loc16_ == MainData.getInstance().spiritGroupData.curPet.uid)
               {
                  this.hasBeenReleaseFightForce = true;
                  MainData.getInstance().groupData.refreshOnFormation();
                  this.generateFightValueChangeAnimation();
               }
               break;
            case NoticeConst.SC_EQUIPPET_CHANGEFIGHT:
               this.hasBeenReleaseFightForce = true;
               MainData.getInstance().groupData.refreshOnFormation();
               this.generateFightValueChangeAnimation();
         }
      }
      
      private function generateFightValueChangeAnimation() : void
      {
         var _loc2_:FightingCapacityChangeADT = null;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         if(BattleConst.isBattle)
         {
            return;
         }
         var _loc1_:uint = MainData.getInstance().groupData.caculateAllHeroesfightingCapacity();
         if(_loc1_ != this.fightingCapacityOldValue)
         {
            _loc2_ = new FightingCapacityChangeADT();
            _loc2_.changeTo = _loc1_;
            if(_loc1_ > this.fightingCapacityOldValue)
            {
               _loc2_.isUp = true;
               _loc3_ = int(this.ANIMATION_MAX_NUM);
               _loc4_ = this.ANIMATION_BASE_DURITION;
               _loc5_ = 0;
               while(_loc5_ < _loc3_ - 1)
               {
                  ++this._tweenIndexKey;
                  this.generateOneAnimation(_loc4_);
                  _loc4_ += this.ANIMATION_UP_DURITION;
                  _loc5_++;
               }
               this.generateOneAnimation(_loc4_,_loc2_);
            }
            else
            {
               _loc2_.isUp = false;
               this.sendNotification(NoticeConst.FIGHT_CAPACITY_CHANGE,_loc2_);
            }
            this.fightingCapacityOldValue = _loc1_;
         }
      }
      
      private function generateOneAnimation(param1:Number = 1, param2:FightingCapacityChangeADT = null) : void
      {
         var lastTime:Number;
         var ui:UISkin;
         var t:uint = 0;
         var baseTime:Number = param1;
         var data:FightingCapacityChangeADT = param2;
         ++this._tweenIndexKey;
         t = this._tweenIndexKey;
         lastTime = 1;
         lastTime = baseTime + Math.random() * 0.2;
         ui = UIManager.getUISkin("grainYellow");
         ui.x = Core.stg.mouseX;
         ui.y = Core.stg.mouseY;
         Core.mainView.addChild(ui);
         this.tweenArray[this._tweenIndexKey] = TweenMax.to(ui,lastTime,{
            "x":170,
            "y":6,
            "onComplete":function():void
            {
               var _loc1_:* = tweenArray[t];
               if(_loc1_)
               {
                  if(_loc1_.target)
                  {
                     DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                  }
                  _loc1_.kill();
               }
               delete tweenArray[t];
               if(data)
               {
                  sendNotification(NoticeConst.FIGHT_CAPACITY_CHANGE,data);
               }
            }
         });
      }
   }
}

