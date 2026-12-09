package train.map.player
{
   import flash.display.Sprite;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.TransFormLib;
   import train.SceneVars;
   import train.compent.RandomBossTooltip;
   
   public class RandomBossMonster extends TownTeamBossMonster
   {
      
      private var _tooltip:Sprite;
      
      public function RandomBossMonster(param1:int, param2:Boolean, param3:String)
      {
         super(param1,param2,param3);
         hpIconBg.visible = hpIcon.visible = hpTxtSprite.visible = true;
      }
      
      override protected function get myImgId() : int
      {
         return info.typeid;
      }
      
      override protected function get myTalks() : Array
      {
         return [];
      }
      
      override public function mouseClickHandler() : void
      {
         MapLine.instance.targetData = null;
         SceneVars.me.findRandomBoss(this.info.randomBossId,false,this.tx,this.ty);
         super.mouseClickHandler();
      }
      
      override public function mouseOverHandler() : void
      {
         this.bodyPanel.transform.colorTransform = TransFormLib.light;
         this._tooltip && this._tooltip.parent && this._tooltip.parent.removeChild(this._tooltip);
         this._tooltip = new RandomBossTooltip(info.level,eName,info.randomBossAwardId);
         this._tooltip.y = -100;
         this._tooltip.mouseChildren = false;
         this._tooltip.mouseEnabled = false;
         AppFacade.instance.sendNotification(NoticeConst.TOWN_ADD_TOP_TOOLTIP,this._tooltip);
      }
      
      override public function mouseOutHandler() : void
      {
         this.bodyPanel.transform.colorTransform = TransFormLib.normal;
         this._tooltip && this._tooltip.parent && this._tooltip.parent.removeChild(this._tooltip);
         this._tooltip = null;
      }
      
      override public function doShowOne() : void
      {
      }
   }
}

