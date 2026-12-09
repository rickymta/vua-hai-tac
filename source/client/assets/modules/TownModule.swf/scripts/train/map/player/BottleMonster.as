package train.map.player
{
   import game.modules.task.autoway.MapLine;
   import train.SceneVars;
   
   public class BottleMonster extends OthRole
   {
      
      public function BottleMonster()
      {
         super();
      }
      
      override public function mouseClickHandler() : void
      {
         MapLine.instance.targetData = null;
         SceneVars.me.findTownTeamBottle(this.info.townTeamBottleId,false,this.tx,this.ty);
      }
   }
}

