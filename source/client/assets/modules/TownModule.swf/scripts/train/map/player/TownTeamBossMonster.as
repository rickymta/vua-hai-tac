package train.map.player
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.task.autoway.MapLine;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import train.SceneVars;
   import train.compent.TownTeamBossTooltip;
   import train.map.avatar.ActionType;
   import train.map.avatar.DirType;
   import util.ChineseString;
   import util.Globalization;
   
   public class TownTeamBossMonster extends BoxAndBossMonsterBoss
   {
      
      private var _bitState:int;
      
      private var _tooltip:TownTeamBossTooltip;
      
      protected var hpTxtSprite:Sprite;
      
      protected var hpTxt:Label;
      
      protected var hpIcon:UISkin;
      
      protected var hpIconBg:UISkin;
      
      private const hpWidth:int = 112;
      
      public function TownTeamBossMonster(param1:int, param2:Boolean, param3:String)
      {
         super(param1,param2,param3);
         this.hpIconBg = addChild(UIManager.getUISkin("pro_bg_small")) as UISkin;
         this.hpIcon = addChild(UIManager.getUISkin("pro_red")) as UISkin;
         this.hpTxtSprite = addChild(new Sprite()) as Sprite;
         this.hpTxt = this.hpTxtSprite.addChild(new Label("",TextFormatLib.format_0xFFFFFF_11px)) as Label;
         this.hpTxt.x = this.hpIcon.x = -51;
         this.hpIconBg.x = this.hpIcon.x - 2;
         this.hpTxt.width = 112;
         this.hpTxt.autoSize = TextFieldAutoSize.CENTER;
         !param2 && (this.hpIconBg.visible = this.hpIcon.visible = this.hpTxtSprite.visible = false);
      }
      
      override protected function get myTalks() : Array
      {
         var _loc1_:XML = XmlManager.abyss_enemyanchorHash[myId];
         var _loc2_:Array = [];
         _loc1_.@armyTalk1 && _loc1_.@armyTalk1 != "" && _loc2_.push(_loc1_.@armyTalk1);
         _loc1_.@armyTalk2 && _loc1_.@armyTalk2 != "" && _loc2_.push(_loc1_.@armyTalk2);
         _loc1_.@armyTalk3 && _loc1_.@armyTalk3 != "" && _loc2_.push(_loc1_.@armyTalk3);
         return _loc2_;
      }
      
      override protected function get myImgId() : int
      {
         var _loc1_:XML = XmlManager.abyss_enemyanchorHash[myId];
         return int(_loc1_.@imgid);
      }
      
      public function get bitState() : int
      {
         return this._bitState;
      }
      
      public function set bitState(param1:int) : void
      {
         this._bitState = param1;
      }
      
      public function general() : void
      {
         this.setActionAndDir(ActionType.action4,DirType.left);
      }
      
      public function fighting() : void
      {
         this.setActionAndDir(ActionType.action5,DirType.left);
      }
      
      override public function mouseOverHandler() : void
      {
         this._tooltip && this.removeChild(this._tooltip);
         this._tooltip = addChild(new TownTeamBossTooltip(myId)) as TownTeamBossTooltip;
         this._tooltip.y = -100;
         this._tooltip.mouseChildren = false;
         this._tooltip.mouseEnabled = false;
      }
      
      override public function mouseOutHandler() : void
      {
         this._tooltip && this.removeChild(this._tooltip);
         this._tooltip = null;
      }
      
      override public function mouseClickHandler() : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         var _loc4_:XML = null;
         if(!clickFlag)
         {
            return;
         }
         var _loc1_:TownMapProxy = AppFacade.instance.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         if(Boolean(_loc1_.townTeamMyData) && _loc1_.townTeamMyData.fightNum == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("townteamfight.30"),
               "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
            });
            return;
         }
         if(this._bitState != 2)
         {
            _loc2_ = "";
            _loc3_ = XmlManager.abyss_enemyanchorHash[myId];
            _loc4_ = XmlManager.abyss_enemyanchorHash[int(_loc3_.@armiesBefore)];
            _loc3_ && _loc4_;
            _loc2_ = StringUtil.substitute(Globalization.getString("townteamfight.7"),_loc4_.@armyName);
            _loc4_ && (_loc2_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
            });
            return;
         }
         MapLine.instance.targetData = null;
         SceneVars.me.findTownTeamArmy(this.info.townTeamBossId,false,this.tx,this.ty);
         super.mouseClickHandler();
      }
      
      override protected function reCoors(param1:int) : void
      {
         super.reCoors(param1);
         if(!isShowTalk)
         {
            return;
         }
         var _loc2_:int = super.getTxtY(param1);
         this.hpIcon.y = _loc2_ + 5;
         this.hpIconBg.y = this.hpIcon.y - 2;
         this.hpTxt.y = _loc2_;
         this.refHp();
      }
      
      public function refHp() : void
      {
         if(!isShowTalk)
         {
            return;
         }
         var _loc1_:int = int(this.hpWidth * (info.townTeamBossHp / info.townTeamBossMaxHp));
         this.hpIcon.setSize(_loc1_,5);
         this.hpIconBg.setSize(this.hpWidth + 4,5 + 5);
         this.hpTxt.text = StringUtil.substitute("{0}/{1}",ChineseString.desNumInSingle(info.townTeamBossHp),ChineseString.desNumInSingle(info.townTeamBossMaxHp));
      }
      
      override protected function getTxtY(param1:int) : int
      {
         return super.getTxtY(param1) - 20;
      }
   }
}

