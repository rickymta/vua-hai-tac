package crossTeamModule.crosslook.mvc.view
{
   import crossTeamModule.crosslook.mvc.controller.CrossLookCommand;
   import crossTeamModule.crosslook.mvc.model.CrossLookProxy;
   import crossTeamModule.crosslook.mvc.view.components.CrossLookTeamWindow;
   import crossTeamModule.crosslook.mvc.view.components.ReadyHeroComp;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CrossLookTeamMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "CrossLookTeamMediator";
      
      private var _crossLookWin:CrossLookTeamWindow;
      
      private var _readyCom:ReadyHeroComp;
      
      public function CrossLookTeamMediator(param1:Object = null)
      {
         this._crossLookWin = param1 as CrossLookTeamWindow;
         super(NAME,this._crossLookWin);
         this._crossLookWin.showHander = this.showHandler;
         this._crossLookWin.addEventListener(CrossLookTeamWindow.EVENT_LOOK_HANDLER,this.toLookHanlder);
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc4_:HeroDetailData = null;
         var _loc8_:* = undefined;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:* = undefined;
         var _loc12_:int = 0;
         var _loc13_:Object = null;
         var _loc14_:int = 0;
         var _loc2_:Object = param1;
         var _loc3_:Array = _loc2_.formation;
         var _loc5_:int = int(_loc2_.team_leader_id);
         var _loc6_:Array = [];
         var _loc7_:Array = [];
         for(_loc8_ in _loc2_.heros)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc2_.heros[_loc8_].length)
            {
               _loc14_ = int(_loc2_.heros[_loc8_][_loc12_].hid);
               if(_loc14_ == _loc2_.team_members[_loc8_].hid)
               {
                  _loc4_ = new HeroDetailData(_loc2_.heros[_loc8_][_loc12_],_loc2_.team_members[_loc8_].uname);
               }
               else
               {
                  _loc4_ = new HeroDetailData(_loc2_.heros[_loc8_][_loc12_]);
               }
               _loc6_[_loc2_.heros[_loc8_][_loc12_].hid] = _loc4_;
               _loc12_++;
            }
            _loc13_ = new Object();
            _loc13_.name = _loc2_.team_members[_loc8_].uname;
            if(_loc5_ == _loc8_)
            {
               _loc13_.type = 0;
            }
            else
            {
               _loc13_.type = 1;
            }
            _loc7_.push(_loc13_);
         }
         _loc9_ = [];
         _loc10_ = 0;
         for(_loc11_ in _loc2_.heros)
         {
            _loc9_[_loc10_] = _loc2_.heros[_loc11_];
            _loc10_++;
         }
         this._crossLookWin.formationComp.updateData(_loc2_.formation,_loc6_);
         this._crossLookWin.initReadyHero(_loc7_);
         this._crossLookWin.updateReadyHero(_loc9_,_loc2_.team_members);
         MainData.getInstance().teamChallengeData.isReMatched = false;
      }
      
      private function toLookHanlder(param1:Event) : void
      {
         if(!MainData.getInstance().teamChallengeData.isReMatched)
         {
            sendNotification(NoticeConst.CS_LOOK_GETTEAMINFO);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("crossserverTeamLook.11"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CROSSTEAM_LOOKWINDOW,NoticeConst.SC_LOOK_GETTEAMINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc11_:* = undefined;
         var _loc12_:int = 0;
         var _loc13_:Object = null;
         var _loc14_:int = 0;
         var _loc15_:* = undefined;
         switch(param1.getName())
         {
            case NoticeConst.SC_CROSSTEAM_LOOKWINDOW:
               _loc2_ = param1.getBody();
               _loc3_ = _loc2_.formation;
               _loc5_ = int(_loc2_.team_leader_id);
               _loc6_ = [];
               _loc7_ = [];
               for(_loc11_ in _loc2_.heros)
               {
                  _loc12_ = 0;
                  while(_loc12_ < _loc2_.heros[_loc11_].length)
                  {
                     _loc14_ = int(_loc2_.heros[_loc11_][_loc12_].hid);
                     if(_loc14_ == _loc2_.team_members[_loc11_].hid)
                     {
                        _loc4_ = new HeroDetailData(_loc2_.heros[_loc11_][_loc12_],_loc2_.team_members[_loc11_].uname);
                     }
                     else
                     {
                        _loc4_ = new HeroDetailData(_loc2_.heros[_loc11_][_loc12_]);
                     }
                     _loc6_[_loc2_.heros[_loc11_][_loc12_].hid] = _loc4_;
                     _loc12_++;
                  }
                  _loc13_ = new Object();
                  _loc13_.name = _loc2_.team_members[_loc11_].uname;
                  if(_loc5_ == _loc11_)
                  {
                     _loc13_.type = 0;
                  }
                  else
                  {
                     _loc13_.type = 1;
                  }
                  _loc7_.push(_loc13_);
               }
               _loc8_ = [];
               _loc9_ = 0;
               for(_loc15_ in _loc2_.heros)
               {
                  _loc8_[_loc9_] = _loc2_.heros[_loc15_];
                  _loc9_++;
               }
               this._crossLookWin.formationComp.updateData(_loc2_.formation,_loc6_);
               this._crossLookWin.initReadyHero(_loc7_);
               this._crossLookWin.updateReadyHero(_loc8_,_loc2_.team_members);
               break;
            case NoticeConst.SC_LOOK_GETTEAMINFO:
               _loc10_ = param1.getBody();
               this.openTeamInfoModule();
         }
      }
      
      private function openTeamInfoModule() : void
      {
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new CrossLookProxy());
         facade.registerCommand(NoticeConst.CS_LOOK_GETTEAMINFO,CrossLookCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(CrossLookProxy.NAME);
         facade.removeCommand(NoticeConst.CS_LOOK_GETTEAMINFO);
      }
   }
}

