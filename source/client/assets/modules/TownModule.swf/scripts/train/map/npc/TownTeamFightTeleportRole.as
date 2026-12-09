package train.map.npc
{
   import game.modules.task.autoway.MapLine;
   import train.SceneVars;
   
   public class TownTeamFightTeleportRole extends TeleportRole
   {
      
      public function TownTeamFightTeleportRole()
      {
         super();
      }
      
      override public function mouseClickHandler() : void
      {
         MapLine.instance.targetData = null;
         SceneVars.me.findTownTeamFightTeleportRole(this.teleportId,this.tx,this.ty);
      }
   }
}

