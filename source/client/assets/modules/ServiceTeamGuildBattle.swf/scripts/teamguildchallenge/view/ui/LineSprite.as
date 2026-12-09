package teamguildchallenge.view.ui
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import teamguildchallenge.proxy.GuildFightInfo;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   import util.Globalization;
   import util.createLabel;
   
   public class LineSprite extends Line
   {
      
      protected var txt_teamName:Label;
      
      protected var txt_guildServerName:Label;
      
      protected var txt_fightForce:Label;
      
      protected var bg:UISkin;
      
      protected var _contW:Number;
      
      protected var _contH:Number;
      
      protected var value_sp:UISprite = new UISprite();
      
      private var overBg:UISkin;
      
      protected var loseMC:UISkin;
      
      public function LineSprite(param1:Number, param2:Number, param3:Number, param4:Number, param5:int, param6:String, param7:UISkin = null)
      {
         this._contH = param2;
         this._contW = param1;
         this.bg = param7 ? param7 : UIManager.getUISkin("TeamChallengeIcon2");
         this.bg.x = -25;
         super(param3,param4,param5,param6);
         addChild(this.value_sp);
         this.txt_guildServerName = createLabel("",-4,15,param1,this.value_sp,"center",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_teamName = createLabel("",-4,28,param1,this.value_sp,"center",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_fightForce = createLabel("",-4,40,param1,this.value_sp,"center",TextFormatLib.format_0xFFE432_12px,[FilterLib.glow_0x272727]);
         pane.addChild(this.bg);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.overBg && this.overBg.parent && pane.removeChild(this.overBg);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.overBg) && Boolean(this.overBg.parent))
         {
            return;
         }
         this.overBg = this.overBg || UIManager.getUISkin("selected_general");
         this.overBg.setSize(this.bg.width + 2,this.bg.height + 2);
         --this.bg.x;
         --this.bg.y;
         pane.addChild(this.overBg);
      }
      
      public function playMC(param1:MovieClip) : void
      {
         var over:Function = null;
         var mc:MovieClip = param1;
         over = function():void
         {
            mc.addFrameScript(mc.totalFrames - 1,null);
            mc.stop();
            mc.parent && removeChild(mc);
         };
         if(pane.scaleX == -1)
         {
            mc.x = this.bg.x - this.bg.width / 2;
         }
         else
         {
            mc.x = this.bg.x + this.bg.width / 2;
         }
         mc.y = this.bg.y + this.bg.height / 2;
         addChild(mc);
         mc.addFrameScript(mc.totalFrames - 1,over);
      }
      
      public function addLoseMC() : void
      {
         this.loseMC = UIManager.getUISkin("lose");
         this.loseMC.x = pane.scaleX == -1 ? this.bg.x - this.loseMC.width : Number(this.bg.x);
         this.loseMC.y = -5;
         addChild(this.loseMC);
      }
      
      public function closeLoseMC() : void
      {
         this.loseMC && this.loseMC.parent && removeChild(this.loseMC);
      }
      
      protected function resizeX() : void
      {
         line.x = this.bg.x + this.bg.width - 4;
      }
      
      override public function setData(param1:GuildFightInfo) : void
      {
         var _loc3_:* = undefined;
         super.setData(param1);
         this.txt_teamName.text = param1.teamName;
         this.txt_guildServerName.text = param1.serverName;
         this.txt_guildServerName.textColor = 65280;
         var _loc2_:int = 0;
         for each(_loc3_ in param1.data.team_members)
         {
            _loc2_ += _loc3_.fight_force;
         }
         if(param1.teamName != null || param1.serverName != null)
         {
            this.txt_fightForce.text = StringUtil.substitute(Globalization.getString("guildService.10"),_loc2_);
            this.txt_fightForce.textColor = 16770098;
         }
         else
         {
            this.txt_fightForce.text = "";
         }
         var _loc4_:TeamGuildChallengeProxy = AppFacade.instance.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         var _loc5_:int = int(MainData.getInstance().teamChallengeData.serverId);
         this.txt_teamName.textColor = 16777215;
         if(Boolean(_loc4_.myTeam) && Boolean(param1.server_id == _loc4_.myTeam.server_id) && param1.leaderId == _loc4_.myTeam.leaderId)
         {
            this.txt_teamName.textColor = 16711680;
         }
      }
      
      override public function addListener() : void
      {
         this.value_sp.addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         this.value_sp.addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      override public function updateState(param1:int) : void
      {
         super.updateState(param1);
         this.resizeX();
         switch(_direction)
         {
            case UP:
               line.y = this.bg.height / 2 + 5;
               break;
            case DOWN:
               line.y = this.bg.height / 2 - 5;
               break;
            default:
               throw new Error(_direction + "该开口方向不存在");
         }
      }
      
      override public function get height() : Number
      {
         return this.bg.height;
      }
      
      override public function get width() : Number
      {
         return this.bg.x + this.bg.width + _lineW;
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.txt_teamName.text = "";
         this.txt_teamName.textColor = 16777215;
         this.closeLoseMC();
      }
      
      override public function set scaleX(param1:Number) : void
      {
         pane.scaleX = param1;
         if(param1 == -1)
         {
            this.txt_teamName.x = -this.txt_teamName.width - this.bg.width / 3 - 0;
            this.txt_guildServerName.x = -this.txt_guildServerName.width - this.bg.width / 3 - 0;
            this.txt_fightForce.x = -this.txt_fightForce.width - this.bg.width / 3 + 3;
         }
      }
   }
}

