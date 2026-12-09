package attackteam.mvc.view
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class TeamInfoPane extends UISprite
   {
      
      public var teamUI:UISkin;
      
      public var teamArr:Array = [];
      
      private var teamObj:Array;
      
      private var teampersonslot:String = "TEAMPERSONSLOT";
      
      public var id:int;
      
      public var selectUI:UISkin;
      
      public function TeamInfoPane(param1:String, param2:int)
      {
         var _loc5_:TeamPersonSlot = null;
         super();
         var _loc3_:UISkin = UIManager.getUISkin("bottomTeamUI");
         _loc3_.setSize(325,67);
         this.addChild(_loc3_);
         this.selectUI = UIManager.getUISkin("teamUI");
         this.selectUI.setSize(325,67);
         this.selectUI.visible = false;
         this.addChild(this.selectUI);
         this.teamUI = UIManager.getUISkin("team" + param1);
         this.teamUI.x = 2;
         this.teamUI.y = 20;
         this.addChild(this.teamUI);
         var _loc4_:int = 0;
         while(_loc4_ < 5)
         {
            _loc5_ = new TeamPersonSlot(this.teampersonslot);
            _loc5_.TeamId = param2 + 1;
            _loc5_.x = 60 + _loc5_.width * _loc4_;
            _loc5_.y = 9;
            _loc5_.addEventListener("addHero",this.addHero_Handler);
            _loc5_.addEventListener("SWITCHFORMAT",this.switchHandler);
            this.addChild(_loc5_);
            this.teamArr.push(_loc5_);
            _loc4_++;
         }
      }
      
      private function switchHandler(param1:BaseEvent) : void
      {
         dispatchEvent(new BaseEvent("switchFormatTeam",param1.data));
      }
      
      public function setTeanData(param1:Array, param2:Array) : void
      {
         var _loc4_:HeroDetailData = null;
         this.teamObj = param2;
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = MainData.getInstance().tavernData.getHeroInfo(int(param1[_loc3_]));
            TeamPersonSlot(this.teamArr[_loc3_]).setItem(_loc4_,true,true);
            _loc3_++;
         }
      }
      
      private function addHero_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         param1.stopImmediatePropagation();
         var _loc4_:Boolean = false;
         var _loc5_:int = this.teamArr.indexOf(param1.currentTarget);
         if(param1.data)
         {
            _loc6_ = 0;
            while(_loc6_ < this.teamObj.length)
            {
               _loc7_ = this.teamObj[_loc6_];
               _loc8_ = _loc7_.indexOf(int(param1.data));
               if(_loc8_ != -1)
               {
                  _loc2_ = int(this.teamObj[_loc6_][_loc8_]);
                  _loc3_ = int(this.teamObj[this.id][_loc5_]);
                  this.teamObj[_loc6_][_loc8_] = _loc3_;
                  this.teamObj[this.id][_loc5_] = _loc2_;
                  _loc4_ = true;
                  break;
               }
               _loc6_++;
            }
            if(!_loc4_)
            {
               if(this.teamObj[this.id][_loc5_] != 0)
               {
                  _loc3_ = int(this.teamObj[this.id][_loc5_]);
                  this.teamObj[this.id][_loc5_] = int(param1.data);
                  _loc2_ = int(param1.data);
               }
               else
               {
                  _loc2_ = int(param1.data);
                  this.teamObj[this.id][_loc5_] = int(param1.data);
               }
            }
            dispatchEvent(new BaseEvent("SMALLtEAMFORMAT",[this.teamObj,_loc2_,this.id + 1,_loc3_,_loc6_]));
         }
         else
         {
            _loc2_ = int(this.teamObj[this.id][_loc5_]);
            this.teamObj[this.id][_loc5_] = 0;
            dispatchEvent(new BaseEvent("SMALLtEAMFORMAT",[this.teamObj,_loc2_,this.id + 1,_loc3_]));
         }
      }
   }
}

