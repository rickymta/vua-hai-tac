package servicechallengeworship.util
{
   import flash.events.MouseEvent;
   import flash.utils.ByteArray;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.seeObjectInfo.command.OtherHeroesGroupData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class LittleFormationComp extends UISprite
   {
      
      private var info_formation_bg:UISkin;
      
      private var my_bg:UISkin;
      
      private var htidHero:int;
      
      public var npcs:Vector.<WorldBossIcon> = new Vector.<WorldBossIcon>();
      
      private var _tips:HeroTips;
      
      private var isReally:int;
      
      private var openBgArr:Array = [];
      
      private var formationBgArr:Array = [];
      
      public function LittleFormationComp()
      {
         super();
         this.createBossSlot();
         this._tips = new HeroTips();
         this._tips.visible = false;
         this.addChild(this._tips);
      }
      
      public function setBossData(param1:Array, param2:String, param3:int, param4:String, param5:int, param6:Object, param7:Boolean = false) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc8_:int = 0;
         while(_loc8_ < param1.length)
         {
            _loc9_ = int(param1[_loc8_].data.htid);
            for(_loc11_ in param1[_loc8_].formation)
            {
               _loc10_ = int(_loc11_);
            }
            Icon(this.npcs[_loc10_]).scaleX = -1;
            this.npcs[_loc10_].data = param1[_loc8_].data;
            _loc12_ = int(param1[_loc8_].data.hid);
            this.npcs[_loc10_].show_info = param6[_loc12_];
            this.npcs[_loc10_].show_info.cur_formation = param6.cur_formation;
            this.npcs[_loc10_].show_info.cur_formation_lv = param6.cur_formation_lv;
            this.npcs[_loc10_].curDay = param3;
            if(param1[_loc8_].data.htid >= 11001 && param1[_loc8_].data.htid <= 11006)
            {
               this.htidHero = param1[_loc8_].data.htid;
            }
            this.npcs[_loc10_].bossName = param4;
            Icon(this.npcs[_loc10_]).addEventListener(MouseEvent.ROLL_OVER,this.mouseRollHandler);
            Icon(this.npcs[_loc10_]).addEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
            Icon(this.npcs[_loc10_]).setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(_loc9_)));
            if(param7)
            {
               Icon(this.npcs[_loc10_]).buttonMode = true;
               Icon(this.npcs[_loc10_]).addEventListener(MouseEvent.CLICK,this.lookDetailHandler);
               UISkin(this.openBgArr[_loc10_]).visible = true;
               UISkin(this.formationBgArr[_loc10_]).visible = true;
            }
            _loc8_++;
         }
      }
      
      private function lookDetailHandler(param1:MouseEvent) : void
      {
         var nameStr:String;
         var showInfo:Object;
         var otherObj:Object;
         var seeUserParams:ModuleParams;
         var event:MouseEvent = param1;
         var ObjClone:Function = function(param1:Object):*
         {
            var _loc2_:ByteArray = new ByteArray();
            _loc2_.writeObject(param1);
            _loc2_.position = 0;
            return _loc2_.readObject();
         };
         var heroesGroupData:OtherHeroesGroupData = new OtherHeroesGroupData();
         var obj:Object = new Object();
         obj[0] = ObjClone(Object(event.currentTarget.data));
         nameStr = "";
         showInfo = event.currentTarget.show_info;
         obj[0].curHp = obj[0].currHp;
         if(obj[0].hasOwnProperty("uname"))
         {
            nameStr = obj[0].uname;
         }
         else
         {
            nameStr = "";
         }
         heroesGroupData.setData(obj,nameStr,0,showInfo.reburthnum,0,0,0,showInfo);
         otherObj = new Object();
         otherObj.userHeros = heroesGroupData;
         otherObj.hireHero = true;
         seeUserParams = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,otherObj,true,true);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,seeUserParams);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         this._tips.visible = false;
      }
      
      private function mouseRollHandler(param1:MouseEvent) : void
      {
         this._tips.setData(param1.currentTarget.data,param1.currentTarget.bossName,param1.currentTarget.curDay);
         this._tips.x = param1.currentTarget.x;
         this._tips.y = param1.currentTarget.y + 50;
         this._tips.visible = true;
      }
      
      private function createBossSlot() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Icon = null;
         var _loc4_:UISkin = null;
         var _loc5_:UISkin = null;
         var _loc6_:UISkin = null;
         this.npcs.length = 0;
         this.formationBgArr = [];
         this.openBgArr = [];
         var _loc1_:int = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = new WorldBossIcon();
               _loc4_ = UIManager.getUISkin("slot_unUse");
               addChild(_loc4_);
               _loc4_.x = 33 + _loc1_ * 80;
               _loc4_.y = 27 + _loc2_ * 80;
               _loc4_.visible = true;
               _loc3_.x = _loc4_.x + 80;
               _loc3_.y = _loc4_.y + 15;
               _loc5_ = UIManager.getUISkin("formation_bg");
               _loc5_.setSize(50,50);
               _loc5_.x = _loc3_.x - 50;
               _loc5_.y = _loc3_.y;
               _loc5_.visible = false;
               _loc6_ = UIManager.getUISkin("slot_open");
               addChild(_loc6_);
               _loc6_.x = _loc4_.x;
               _loc6_.y = _loc4_.y;
               _loc6_.visible = false;
               this.openBgArr.push(_loc6_);
               this.formationBgArr.push(_loc5_);
               addChild(_loc5_);
               addChild(_loc3_);
               this.npcs.push(_loc3_);
               _loc4_.x += 20;
               _loc6_.x += 20;
               _loc2_++;
            }
            _loc1_++;
         }
      }
   }
}

