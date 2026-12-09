package train.map.player
{
   import flash.geom.Point;
   import game.manager.XmlManager;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import train.SceneVars;
   import train.map.avatar.ActionType;
   import train.map.avatar.DirType;
   import util.Globalization;
   
   public class BoxMonster extends BoxAndBossMonsterBoss
   {
      
      private var _clickState:int;
      
      public function BoxMonster(param1:int, param2:Boolean, param3:String)
      {
         super(param1,param2,param3);
      }
      
      override protected function get myTalks() : Array
      {
         var _loc1_:XML = XmlManager.abyss_triggerHash[myId];
         var _loc2_:Array = [];
         _loc1_.@talk1 && _loc1_.@talk1 != "" && _loc2_.push(_loc1_.@talk1);
         _loc1_.@talk2 && _loc1_.@talk2 != "" && _loc2_.push(_loc1_.@talk2);
         _loc1_.@talk3 && _loc1_.@talk3 != "" && _loc2_.push(_loc1_.@talk3);
         return _loc2_;
      }
      
      override protected function get myImgId() : int
      {
         var _loc1_:XML = XmlManager.abyss_triggerHash[myId];
         return int(_loc1_.@imgid);
      }
      
      public function get clickState() : int
      {
         return this._clickState;
      }
      
      public function set clickState(param1:int) : void
      {
         this._clickState = param1;
      }
      
      public function openBox() : void
      {
         this.setActionAndDir(ActionType.action2,DirType.left);
      }
      
      public function closeBox() : void
      {
         this.setActionAndDir(ActionType.action3,DirType.left);
      }
      
      override public function mouseClickHandler() : void
      {
         var _loc1_:XML = null;
         var _loc2_:XML = null;
         if(!clickFlag)
         {
            return;
         }
         if(this._clickState == 1)
         {
            _loc1_ = XmlManager.abyss_triggerHash[info.townTeamBoxId];
            _loc2_ = XmlManager.abyss_enemyanchorHash[int(_loc1_.@openByArmyId)];
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("townteamfight.29"),_loc2_.@armyName),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
            });
            return;
         }
         if(this._clickState != 2)
         {
            return;
         }
         MapLine.instance.targetData = null;
         SceneVars.me.findTownTeamBox(this.info.townTeamBoxId,false,this.tx,this.ty);
         super.mouseClickHandler();
      }
   }
}

