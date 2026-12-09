package game.modules.world.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.world.WorldListConfInfo;
   import game.modules.world.mediator.WorldResourcesSceneMediator;
   import game.modules.world.model.FestivalsVO;
   import game.modules.world.model.MineResInfo;
   import game.modules.world.proxys.WorldProxy;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.com.AreaPage;
   import game.modules.world.view.com.InEffectPanel;
   import game.modules.world.view.com.LookResPanel;
   import game.modules.world.view.com.TitlePanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.TransFormLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.toolTip.ToolTip;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.NameTools;
   import util.time.TimeManager;
   
   public class WorldResourcesScene extends UISprite implements IModulePart
   {
      
      private var _sceneView:UISprite;
      
      private var _uiView:UISprite;
      
      private var _confList:Array;
      
      private var _curConfInfo:WorldListConfInfo;
      
      private var _resList:MovieClip;
      
      private var _bgMc:MovieClip;
      
      private var _maxCount:int = 16;
      
      public var lblcurNumber:TextInput;
      
      public var portId:int;
      
      public var pageData:Array;
      
      public var areaPage:AreaPage;
      
      public var titlePanel:TitlePanel;
      
      public var resStateWin:ResourceStateWin;
      
      public var lookResPanel:LookResPanel;
      
      private var _tip:ToolTip;
      
      private var _btn_NewWorldMine:ImgButton;
      
      private var _festivalsCD:Label;
      
      public function WorldResourcesScene()
      {
         super();
         this.initConf();
         this.init();
         AppFacade.instance.registerMediator(new WorldResourcesSceneMediator(null,this));
         this.resetPos();
         this.isLive = false;
      }
      
      private function initConf() : void
      {
         this._confList = [];
         var _loc1_:WorldListConfInfo = new WorldListConfInfo();
         _loc1_.clName = "word.resList1";
         _loc1_.clbgName = "word.resBg1";
         this._confList.push(_loc1_);
      }
      
      public function resetPos() : void
      {
         this.titlePanel.x = Core.stgW - this.titlePanel.width - 10;
         this.resStateWin.x = Core.stgW - 230;
         this.resStateWin.y = 130;
         this._sceneView.x = Core.stgW - 1260 >> 1;
         this.areaPage.x = (Core.stgW - this.areaPage.width >> 1) - 40;
         this.areaPage.y = Core.stgH - 121 - 25;
         this.lookResPanel.x = Core.stgW - this.lookResPanel.width - 20;
         this.lookResPanel.y = 443;
         this._btn_NewWorldMine.x = Core.stgW - this._btn_NewWorldMine.width - 440;
         this._btn_NewWorldMine.y = 32;
         this._festivalsCD.parent.x = Core.stgW - this._festivalsCD.parent.width >> 1;
      }
      
      private function init() : void
      {
         this._sceneView = new UISprite();
         addChild(this._sceneView);
         this._uiView = new UISprite();
         addChild(this._uiView);
         var _loc1_:int = 576;
         var _loc2_:int = 536;
         this.areaPage = new AreaPage();
         addChild(this.areaPage);
         this.lookResPanel = new LookResPanel();
         addChild(this.lookResPanel);
         this.titlePanel = new TitlePanel("btnPort");
         addChild(this.titlePanel);
         this.titlePanel.y = 30;
         this._btn_NewWorldMine = addChild(new ImgButton(UIManager.getMultiUISkin("btn_NewWorldMine"))) as ImgButton;
         this._btn_NewWorldMine.addEventListener(MouseEvent.CLICK,this.newWorldMineMouseClick);
         var _loc3_:WorldProxy = AppFacade.instance.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         this._btn_NewWorldMine.setToolTip(StringUtil.substitute(Globalization.getString("NewWorldMine.1"),_loc3_.newWorldMineNeedLevel,_loc3_.newWorldMineStartTime[0],_loc3_.newWorldMineEndTime[0]));
         this._btn_NewWorldMine.visible = false;
         var _loc4_:int = 0;
         this._curConfInfo = this._confList[_loc4_];
         this._resList = this._curConfInfo.newResListMc();
         this._sceneView.addChild(this._resList);
         this.stopAll();
         this.resStateWin = new ResourceStateWin();
         addChild(this.resStateWin);
         this.resStateWin.show(null);
         var _loc5_:UISprite = addChild(new UISprite()) as UISprite;
         _loc5_.visible = false;
         var _loc6_:UISkin = _loc5_.addChild(UIManager.getUISkin("descBorder")) as UISkin;
         _loc6_.setSize(215,35);
         var _loc7_:Label = _loc5_.addChild(new Label(Globalization.getString("WorldResourcesSceneFestivalsCD"),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc7_.x = 20;
         _loc7_.y = 10;
         this._festivalsCD = _loc5_.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._festivalsCD.x = _loc7_.x + _loc7_.textWidth + 6;
         this._festivalsCD.y = _loc7_.y;
         this.resetPos();
      }
      
      private function newWorldMineMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:WorldProxy = AppFacade.instance.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         var _loc3_:Number = TimeManager.getInstance().getTime();
         if(MainData.getInstance().groupData.roleModle.level < _loc2_.newWorldMineNeedLevel)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("NewWorldMine.14"),_loc2_.newWorldMineNeedLevel),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else if(_loc3_ < _loc2_.newWorldMineStartTime[1] && _loc3_ > _loc2_.newWorldMineEndTime[1])
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("NewWorldMine.15"),_loc2_.newWorldMineStartTime[0],_loc2_.newWorldMineEndTime[0]),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            GameScene.enterScene(GameScene.NEW_WORLD_MINE_MODULE);
         }
      }
      
      private function stopAll() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:AutoLoadBmp = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._resList.numChildren)
         {
            _loc2_ = this._resList.getChildAt(_loc1_) as MovieClip;
            _loc2_.mouseEnabled = false;
            _loc2_.stop();
            _loc2_["flags"].gotoAndStop(1);
            _loc2_["flags"].visible = false;
            _loc2_["flags"].mouseChildren = false;
            _loc2_["flags"].mouseEnabled = false;
            _loc2_["ownIcon"].visible = false;
            _loc2_["ownIcon"].stop();
            _loc2_["ownIcon"].mouseChildren = false;
            _loc2_["ownIcon"].mouseEnabled = false;
            _loc2_["campFlags"].stop();
            _loc2_["campFlags"].visible = false;
            _loc2_["campFlags"].mouseChildren = false;
            _loc2_["campFlags"].mouseEnabled = false;
            _loc2_["excavate"].stop();
            _loc2_["excavate"].visible = false;
            _loc2_["excavate"].mouseChildren = false;
            _loc2_["excavate"].mouseEnabled = false;
            _loc2_["excavateBigBang"].stop();
            _loc2_["excavateBigBang"].visible = false;
            _loc2_["excavateBigBang"].mouseChildren = false;
            _loc2_["excavateBigBang"].mouseEnabled = false;
            _loc2_["smallsmoke_mc"].stop();
            _loc2_["smallsmoke_mc"].visible = false;
            _loc2_["smallsmoke_mc"].mouseChildren = false;
            _loc2_["smallsmoke_mc"].mouseEnabled = false;
            if(!_loc2_["flags"]["gicon"])
            {
               _loc3_ = new AutoLoadBmp();
               _loc2_["flags"]["gicon"] = _loc3_;
               MovieClip(_loc2_["flags"]).addChild(_loc3_);
            }
            _loc2_["festivals_elves"].stop();
            _loc2_["festivals_elves"].visible = false;
            _loc2_["festivals_elves"].mouseChildren = false;
            _loc2_["festivals_elves"].mouseEnabled = false;
            _loc2_["festivals_down"].stop();
            _loc2_["festivals_down"].visible = false;
            _loc2_["festivals_down"].mouseChildren = false;
            _loc2_["festivals_down"].mouseEnabled = false;
            _loc2_["playerName"].mouseEnabled = false;
            _loc2_["level"].mouseEnabled = false;
            _loc2_["mine"].addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
            _loc2_["mine"].addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            _loc2_["mine"].stop();
            _loc2_["mine"].buttonMode = true;
            _loc2_["mine"].addEventListener(MouseEvent.CLICK,this.itemMouseClick);
            _loc2_.visible = false;
            _loc1_++;
         }
      }
      
      private function itemMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_QuarryInfoWindow,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         var _loc3_:MineResInfo = param1.currentTarget.parent["data"];
         _loc2_.data = _loc3_;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc11_:String = null;
         var _loc2_:DisplayObject = param1.currentTarget.parent as DisplayObject;
         if(_loc2_)
         {
            _loc2_.transform.colorTransform = TransFormLib.light;
         }
         var _loc3_:String = "";
         var _loc4_:MineResInfo = param1.currentTarget.parent["data"];
         var _loc5_:int = TimeManager.setTimezoneOffset(_loc4_.due_time * 1000).time / 1000 - TimeManager.getInstance().getTime() / 1000;
         var _loc7_:String = "{_CONTENT_}";
         var _loc8_:String = "<font color=\'#00ff00\'>" + _loc7_ + "</font> : ";
         var _loc9_:String = "<font color=\'#00a8ff\'>" + _loc7_ + "</font>";
         var _loc10_:String = _loc8_.replace(_loc7_,Globalization.getString("Globalization.57"));
         if(_loc5_ > 0)
         {
            _loc3_ += _loc10_ + _loc9_.replace(_loc7_,CountTimer.formatTime(_loc5_,0));
            _loc11_ = "\n" + _loc8_.replace(_loc7_,Globalization.getString("Gl.189"));
            _loc6_ = _loc4_.plunder_protect_time - TimeManager.getInstance().getTime() / 1000;
            if(_loc4_.is_excavate)
            {
               if(_loc6_ > 0)
               {
                  _loc3_ += _loc11_ + _loc9_.replace(_loc7_,CountTimer.formatTime(_loc6_,0));
               }
               else
               {
                  _loc3_ += _loc11_ + _loc9_.replace(_loc7_,Globalization.getString("Gl.192"));
               }
            }
            else
            {
               _loc3_ += _loc11_ + _loc9_.replace(_loc7_,Globalization.getString("world.8"));
            }
         }
         else
         {
            _loc3_ += _loc10_ + _loc9_.replace(_loc7_,Globalization.getString("Globalization.266"));
         }
         this._tip = Core.stg.addChild(new ToolTip(_loc3_)) as ToolTip;
         var _loc12_:Point = param1.currentTarget.localToGlobal(new Point(param1.currentTarget.width,param1.currentTarget.height));
         _loc12_ = this.getToolTipPosition(new Point(_loc12_.x,_loc12_.y));
         this._tip.x = _loc12_.x;
         this._tip.y = _loc12_.y;
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget.parent as DisplayObject;
         if(_loc2_)
         {
            _loc2_.transform.colorTransform = TransFormLib.normal;
         }
         if(this._tip)
         {
            Core.stg.removeChild(this._tip);
            this._tip = null;
         }
      }
      
      private function getToolTipPosition(param1:Point) : Point
      {
         param1.x > Core.stgW - this._tip.width - 3 && (param1.x = Core.stgW - this._tip.width - 3);
         param1.x < 0 && (param1.x = 0);
         param1.y > Core.stgH - this._tip.height && (param1.y = param1.y - (this.height + this._tip.height));
         return param1;
      }
      
      private function refresh(param1:Array) : void
      {
         var _loc3_:Object = null;
         var _loc4_:MovieClip = null;
         this.stopAll();
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            _loc4_ = this._resList.getChildByName("res" + _loc3_.posInx) as MovieClip;
            _loc4_.visible = true;
            _loc4_["mine"].gotoAndStop(_loc3_["mineTypeId"]);
            _loc4_["playerName"].text = _loc3_["playerName"] ? _loc3_["playerName"] : "";
            _loc4_["level"].text = _loc3_["level"] ? "Lv." + _loc3_["level"] : "";
            if(_loc3_["userID"] == MainData.getInstance().userData.uid)
            {
               _loc4_["ownIcon"].visible = true;
               _loc4_["ownIcon"].play();
            }
            if(_loc3_.guild_id)
            {
               AutoLoadBmp(_loc4_["flags"]["gicon"]).setUrl(UrlManager.getEmblemSmallUrl(_loc3_.guildTypeId));
               _loc4_["flags"].visible = true;
            }
            if(_loc3_.group_id)
            {
               _loc4_["campFlags"].visible = true;
               _loc4_["campFlags"].gotoAndStop(WordMapUtil.campFlagId(_loc3_.group_id));
            }
            if(_loc3_.plunder_protect_time - TimeManager.getInstance().getTime() / 1000 > 0)
            {
               _loc4_["smallsmoke_mc"].visible = true;
               _loc4_["smallsmoke_mc"].play();
            }
            else if(_loc3_.is_excavate)
            {
               if(int(_loc3_["mineTypeId"]) == 7)
               {
                  _loc4_["excavateBigBang"].visible = true;
                  _loc4_["excavateBigBang"].play();
               }
               else
               {
                  _loc4_["excavate"].visible = true;
                  _loc4_["excavate"].play();
               }
            }
            _loc4_["data"] = _loc3_;
            _loc2_++;
         }
      }
      
      private function initShow() : void
      {
         this._bgMc = this._curConfInfo.newBgMc();
         this._sceneView.addChildAt(this._bgMc,0);
         this.stopAll();
      }
      
      private function clear() : void
      {
         if(this._bgMc)
         {
            this._bgMc.parent.removeChild(this._bgMc);
            this._bgMc = null;
         }
      }
      
      public function show(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.portId = param1[0];
         this.initShow();
         this.pageData = XmlManager.seaPortConf[this.portId].@resGroup.split(",");
         var _loc2_:Array = [];
         for each(_loc3_ in param1[1])
         {
            _loc2_.push(_loc3_);
         }
         _loc4_ = 1;
         if(_loc2_.length)
         {
            _loc5_ = int(_loc2_[0].port_id);
            if(_loc5_ == this.portId)
            {
               _loc2_.sortOn("page_id",Array.NUMERIC);
               _loc4_ = int(_loc2_[0].page_id);
            }
         }
         this.areaPage.initPage(_loc4_,this.pageData.length);
         this.callPageData(this.getPageInx(this.areaPage.curPage));
         this.checkGuide();
      }
      
      private function getPageInx(param1:int) : int
      {
         return param1;
      }
      
      public function callPageData(param1:int) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_RESOURCELIST,[this.portId,param1]);
      }
      
      public function refreshData(param1:Object) : void
      {
         var _loc2_:int = this.areaPage.curPage;
         this.areaPage.initPage(_loc2_,this.pageData.length);
         var _loc3_:int = int(this.pageData[_loc2_ - 1]);
         this.build(_loc3_,param1);
         var _loc4_:String = StringUtil.substitute("{0}",XmlManager.resConf[_loc3_].@name);
         var _loc5_:InEffectPanel = InEffectPanel.show(_loc4_);
         _loc5_.x = Core.stgW - _loc5_.width >> 1;
         _loc5_.y = Core.stgH - _loc5_.height >> 1;
         addChild(_loc5_);
      }
      
      private function build(param1:int, param2:Object) : void
      {
         var _loc6_:String = null;
         var _loc7_:MineResInfo = null;
         var _loc8_:Object = null;
         var _loc3_:XML = XmlManager.resConf[param1];
         this.areaPage.titleName = _loc3_.@name;
         var _loc4_:Array = [];
         var _loc5_:int = 1;
         while(_loc5_ <= this._maxCount)
         {
            _loc6_ = _loc3_["@resName" + _loc5_];
            if(_loc6_ != "")
            {
               _loc7_ = new MineResInfo();
               _loc7_.resName = _loc3_["@resName" + _loc5_];
               _loc7_.posInx = _loc5_;
               _loc7_.uid = _loc5_;
               _loc7_.mineTypeId = _loc3_["@iconId" + _loc5_];
               _loc7_.resAtt = _loc3_["@resAtt" + _loc5_];
               _loc7_.pageId = _loc3_.@id;
               _loc7_.portid = this.portId;
               if(!(param2[_loc5_] as Array))
               {
                  _loc8_ = param2[_loc5_];
                  _loc7_.playerName = NameTools.filterMyName(_loc8_.uname,_loc8_.uid);
                  _loc7_.level = _loc8_.level;
                  _loc7_.guild_id = _loc8_.guild_id;
                  _loc7_.guild_name = NameTools.filterGuildName(_loc8_.guild_name,_loc8_.guild_id);
                  _loc7_.userID = _loc8_.uid;
                  _loc7_.guildTypeId = _loc8_.guild_emblem;
                  _loc7_.due_time = _loc8_.due_time;
                  _loc7_.protect_time = TimeManager.setTimezoneOffset(_loc8_.protect_time * 1000).time / 1000;
                  _loc7_.group_id = _loc8_.group_id;
                  _loc7_.is_excavate = _loc8_.is_excavate;
                  _loc7_.plunder_time = _loc8_.plunder_time;
                  _loc7_.occupyTime = TimeManager.setTimezoneOffset(_loc8_.occpuy_time * 1000).time / 1000;
                  _loc7_.plunder_protect_time = TimeManager.setTimezoneOffset(_loc8_.plunder_protect_time * 1000).time / 1000;
                  _loc7_.gold_extend_count = _loc8_.gold_extend_count;
               }
               _loc4_.push(_loc7_);
            }
            _loc5_++;
         }
         this.refresh(_loc4_);
      }
      
      public function updateFestivals(param1:Dictionary, param2:Number) : void
      {
         var _loc3_:* = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:FestivalsVO = null;
         if(this._resList)
         {
            _loc3_ = int(this._resList.numChildren - 1);
            while(_loc3_ > -1)
            {
               _loc4_ = this._resList.getChildAt(_loc3_) as MovieClip;
               _loc5_ = param1[this.areaPage.curPage + _loc4_.name];
               if(_loc5_)
               {
                  if(param2 < _loc5_.start_time || param2 > _loc5_.end_time)
                  {
                     if(_loc4_["festivals_elves"].visible)
                     {
                        _loc4_["festivals_elves"].stop();
                        _loc4_["festivals_down"].stop();
                        _loc4_["festivals_elves"].visible = false;
                        _loc4_["festivals_down"].visible = false;
                        (_loc4_["data"] as MineResInfo).festivals_start_time = 0;
                        (_loc4_["data"] as MineResInfo).festivals_end_time = 0;
                     }
                  }
                  else if(!_loc4_["festivals_elves"].visible)
                  {
                     _loc4_["festivals_elves"].gotoAndPlay(1);
                     _loc4_["festivals_down"].gotoAndPlay(1);
                     _loc4_["festivals_elves"].visible = true;
                     _loc4_["festivals_down"].visible = true;
                     (_loc4_["data"] as MineResInfo).festivals_start_time = _loc5_.start_time;
                     (_loc4_["data"] as MineResInfo).festivals_end_time = _loc5_.end_time;
                  }
               }
               _loc3_--;
            }
         }
      }
      
      public function updateFestivalsCD(param1:String = null) : void
      {
         if(param1)
         {
            this._festivalsCD.parent.visible = true;
            this._festivalsCD.text = param1;
         }
         else
         {
            this._festivalsCD.parent.visible = false;
            this._festivalsCD.text = "";
         }
      }
      
      private function checkGuide() : void
      {
         GuideManager.getInstance().getRunningGuide(Step.RESOURCES,this.titlePanel);
      }
      
      private function hideGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.titlePanel);
      }
      
      public function close() : void
      {
         if(this._tip)
         {
            Core.stg.removeChild(this._tip);
            this._tip = null;
         }
         this.hideGuide();
         this.clear();
         this.stopAll();
      }
      
      override public function dispose() : void
      {
         this.hideGuide();
         this.clear();
         this._resList = null;
         AppFacade.instance.removeMediator(WorldResourcesSceneMediator.NAME);
         super.dispose();
      }
   }
}

