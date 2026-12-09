package train.map.player
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.progressBar.ProgressBar;
   import train.SceneVars;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GuildDefendMonster extends OthRole
   {
      
      private var _hpBar:ProgressBar;
      
      public function GuildDefendMonster()
      {
         super();
         this._hpBar = new ProgressBar(UIManager.getUISkin("pro_red_small"),UIManager.getUISkin("pro_bg_small"),90);
         this.addChild(this._hpBar);
      }
      
      override protected function updateNameY(param1:int) : void
      {
         super.updateNameY(param1);
         this._hpBar.y = param1 + 5;
         this._hpBar.x = -30;
      }
      
      override public function mouseClickHandler() : void
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         var _loc2_:Number = Number(MainData.getInstance().guildData.fight_cd_time);
         var _loc3_:Number = Number(TimeManager.getDiffTime(_loc1_,_loc2_));
         if(_loc3_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.42"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(info.townTeamBossHp <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.422"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(info.townTeamBossHp > 0)
         {
            MapLine.instance.targetData = null;
            SceneVars.me.findGuildDefendBoss(this.info.uid,false,this.tx,this.ty);
         }
      }
      
      public function updateHp() : void
      {
         if(info.townTeamBossHp <= 0)
         {
            return;
         }
         this._hpBar.updateProgressByVal(info.townTeamBossHp,info.townTeamBossMaxHp);
      }
   }
}

