package display
{
   import application.model.BattleDataProxy;
   import application.view.battleResult.BattleResultProgressBar;
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class UserInfoToolTip extends UISprite
   {
      
      private var _hpProcessBar:BattleResultProgressBar;
      
      private var _angryProcessBar:BattleResultProgressBar;
      
      private var _backGround:UISkin;
      
      private var _id:uint;
      
      private var _imgBG:Bitmap;
      
      private var _heroImg:Bitmap;
      
      private var _userName:Label;
      
      private var _userLevel:Label;
      
      private var _rageSkillName:Label;
      
      private var _uid:uint;
      
      private var _bufferList:List;
      
      private var _buffs:Array;
      
      private var _buffTimer:int;
      
      public function UserInfoToolTip()
      {
         super();
         this._backGround = new UISkin(SourceManager.instance.getBitmapDataByName("battle_toolTipBackground"),new Rectangle(12,37,23,7));
         this.addChild(this._backGround);
         this._backGround.width = 234;
         this._backGround.height = 88;
         var _loc1_:UISkin = SourceManager.instance.getSkinByName(BattleSkinNames.TOOLTIP_RED_PROGRESS_BAR_PROGRESSSKIN);
         var _loc2_:UISkin = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_PROGRESS_BG_SKIN);
         this._hpProcessBar = new BattleResultProgressBar(1000,1000,Globalization.getString("hero.96"),_loc1_,_loc2_,115);
         this.addChild(this._hpProcessBar);
         this._hpProcessBar.x = 110;
         this._hpProcessBar.y = 30;
         var _loc3_:UISkin = SourceManager.instance.getSkinByName(BattleSkinNames.TOOLTIP_ORANGE_PROGRESS_BAR_PROGRESSSKIN);
         var _loc4_:UISkin = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_PROGRESS_BG_SKIN);
         this._angryProcessBar = new BattleResultProgressBar(50,10,Globalization.getString("battle.7"),_loc3_,_loc4_,115);
         this._angryProcessBar.showCurrentAndMax = false;
         this.addChild(this._angryProcessBar);
         this._angryProcessBar.x = 110;
         this._angryProcessBar.y = 47;
         this._imgBG = new Bitmap(SourceManager.instance.getBitmapDataByName("battle_toolTipImgBackground"));
         this._imgBG.width = 72;
         this._imgBG.height = 72;
         this._imgBG.x = 8;
         this._imgBG.y = 8;
         this.addChild(this._imgBG);
         this._heroImg = new Bitmap();
         this._heroImg.x = 9;
         this._heroImg.y = 9;
         this.addChild(this._heroImg);
         this._userName = new Label("name",new TextFormat("宋体",12,16774606),[new GlowFilter(2565927,1,2,2,10)]);
         this._userName.x = 120;
         this._userName.y = 11;
         this.addChild(this._userName);
         this._userLevel = new Label("lv100",new TextFormat("Verdana",11,16759090),[new GlowFilter(2565927,1,2,2,10)]);
         this._userLevel.x = 82;
         this._userLevel.y = 11;
         this.addChild(this._userLevel);
         this._rageSkillName = new Label("",new TextFormat("宋体",12,16759090),[new GlowFilter(2565927,1,2,2,10)],false);
         this._rageSkillName.x = 82;
         this._rageSkillName.y = 61;
         this.addChild(this._rageSkillName);
         this._rageSkillName.width = this.width - 85;
         this._bufferList = addChild(new List(230,42,new ClassFactory(UserInfoTooltipBuffItem))) as List;
         this._bufferList.y = 88;
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function refresh(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:BattleDataProxy = null;
         var _loc7_:uint = 0;
         var _loc8_:Buff = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         if(this.stage == null)
         {
            return;
         }
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         if(_loc2_)
         {
            _loc3_ = Math.min(_loc2_.currentHP,_loc2_.maxHP) / _loc2_.maxHP;
            this._hpProcessBar.updateProgressByVal(Math.min(_loc2_.currentHP,_loc2_.maxHP),_loc2_.maxHP);
            this._userName.text = _loc2_.name + "";
            _loc4_ = _loc2_.currentAngryPoint > _loc2_.maxAngryPoint ? int(_loc2_.maxAngryPoint) : _loc2_.currentAngryPoint;
            _loc5_ = _loc4_ / _loc2_.maxAngryPoint;
            this._angryProcessBar.updateProgressByVal(_loc2_.currentAngryPoint,100);
            this._angryProcessBar.valueInfo.text = _loc2_.currentAngryPoint.toString();
            _loc6_ = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
            _loc7_ = uint(_loc2_.rageSkill);
            this._userLevel.text = "lv" + _loc2_.level;
            this._rageSkillName.text = Globalization.getString("trainHero.19") + ":" + SkillAndBuffXMLManager.indexSkillName(_loc7_);
            if(!this._heroImg.bitmapData || this._uid != param1)
            {
               this._uid = param1;
               if(Core.dataLib.chkData(_loc2_.BigHeadImgURL))
               {
                  this._heroImg.bitmapData = Core.dataLib.getImgData(_loc2_.BigHeadImgURL);
               }
               else
               {
                  _loc2_ && _loc2_.BigHeadImgURL && Core.dataLib.load([_loc2_.BigHeadImgURL],this.complete_Handler);
               }
            }
            this._backGround.height = 88;
            this._bufferList.clearAll();
            this.clearBuffs();
            if(Boolean(_loc2_.playerUI.buffList) && Boolean(_loc2_.playerUI.buffList.length))
            {
               this._buffs = [];
               for each(_loc8_ in _loc2_.playerUI.buffList)
               {
                  _loc9_ = SkillAndBuffXMLManager.indexBuffClassName(_loc8_.id);
                  _loc10_ = SkillAndBuffXMLManager.indexBuffInfo(_loc8_.id);
                  if(!(_loc9_ == null || _loc9_ == "" || _loc10_ != "1"))
                  {
                     this._buffs.push(_loc8_.id);
                  }
               }
               this._backGround.height = 95 + 42 * Math.min(this._buffs.length,3);
               this.doShowBuffs();
               this._buffTimer = setInterval(this.showBuffs,1000);
            }
         }
      }
      
      private function clearBuffs() : void
      {
         if(this._buffTimer)
         {
            clearInterval(this._buffTimer);
         }
         this._buffTimer = 0;
      }
      
      private function showBuffs() : void
      {
         if(this._buffs.length <= 3)
         {
            return;
         }
         var _loc1_:* = this._buffs.shift();
         this._buffs.push(_loc1_);
         this.doShowBuffs();
      }
      
      private function doShowBuffs() : void
      {
         this._bufferList.clearAll();
         var _loc1_:int = int(this._buffs.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_ && _loc2_ < 3)
         {
            this._bufferList.addItem(this._buffs[_loc2_]);
            _loc2_++;
         }
      }
      
      private function complete_Handler() : void
      {
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(_loc1_)
         {
            this._heroImg.bitmapData = Core.dataLib.getImgData(_loc1_.BigHeadImgURL);
         }
      }
      
      public function set id(param1:uint) : void
      {
         this._uid = param1;
      }
      
      override public function dispose() : void
      {
         var _loc4_:PlayerRole = null;
         var _loc1_:Vector.<PlayerModel> = PlayerListModel.instance.playerList;
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_].playerUI;
            _loc4_.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            _loc4_.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            _loc3_++;
         }
         this.clearBuffs();
         this._bufferList.clearAll();
         super.dispose();
      }
      
      public function start() : void
      {
         var _loc4_:PlayerRole = null;
         var _loc1_:Vector.<PlayerModel> = PlayerListModel.instance.playerList;
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_].playerUI;
            _loc4_.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            _loc3_++;
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         var _loc4_:int = 0;
         param1.stopPropagation();
         var _loc2_:PlayerRole = param1.currentTarget as PlayerRole;
         if(_loc2_)
         {
            this.x = _loc2_.x;
            this.y = _loc2_.y - _loc2_.height / 2;
            _loc2_.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            _loc2_.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            DisplayHelper.removeFromStage(this);
            if(SourceManager.instance.magicLayer)
            {
               SourceManager.instance.magicLayer.addChild(this);
               this.refresh(_loc2_.uid);
               _loc3_ = this.localToGlobal(new Point(0,0));
               _loc4_ = _loc3_.y + this._backGround.height - 660;
               if(_loc4_ > 0)
               {
                  this.y -= _loc4_ + 10;
               }
            }
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:PlayerRole = param1.currentTarget as PlayerRole;
         if(_loc2_)
         {
            if(this.parent)
            {
               this.parent.removeChild(this);
            }
            _loc2_.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOver);
         }
      }
   }
}

