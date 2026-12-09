package guildChallenge.view.ui
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import guildChallenge.proxy.GuildFightInfo;
   import mmo.Config;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class LineSprite extends Line
   {
      
      protected var txt_guildName:Label;
      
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
         this.bg = param7 ? param7 : UIManager.getUISkin("guildWar_infobg");
         super(param3,param4,param5,param6);
         addChild(this.value_sp);
         this.txt_guildServerName = createLabel("",6,10,param1,this.value_sp,"center",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_guildName = createLabel("",6,28,param1,this.value_sp,"center",TextFormatLib.format_0xFFE432_12px,[FilterLib.glow_0x272727]);
         this.txt_fightForce = createLabel("",6,46,param1,this.value_sp,"center",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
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
         super.setData(param1);
         this.txt_guildName.text = param1.guildName;
         this.txt_guildServerName.text = param1.serverName;
         if(param1.guildName != null || param1.serverName != null)
         {
            this.txt_fightForce.text = StringUtil.substitute(Globalization.getString("guildService.10"),param1.fight_force);
         }
         else
         {
            this.txt_fightForce.text = "";
         }
         var _loc2_:int = int(Config.serverID.replace("game",""));
         if(MainData.getInstance().userData.guild_id == param1.guild_id && _loc2_ == param1.server_id)
         {
            this.txt_guildName.textColor = 16711680;
         }
         else
         {
            this.txt_guildName.textColor = 16770098;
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
         this.txt_guildName.text = "";
         this.txt_guildName.textColor = 16759090;
         this.closeLoseMC();
      }
      
      override public function set scaleX(param1:Number) : void
      {
         pane.scaleX = param1;
         if(param1 == -1)
         {
            this.txt_guildName.x = -this.txt_guildName.width - this.bg.width / 3 - 16;
            this.txt_guildServerName.x = -this.txt_guildServerName.width - this.bg.width / 3 - 16;
            this.txt_fightForce.x = -this.txt_fightForce.width - this.bg.width / 3 - 16;
         }
      }
   }
}

