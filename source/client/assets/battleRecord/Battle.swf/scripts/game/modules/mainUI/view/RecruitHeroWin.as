package game.modules.mainUI.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.battle.BattleConst;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   
   public class RecruitHeroWin extends WindowModel
   {
      
      private var heroHead:Icon;
      
      private var hearUrl:String;
      
      private var newheroName:Label;
      
      private var step:int;
      
      private var _curMapID:int;
      
      private var _htid:int;
      
      public function RecruitHeroWin()
      {
         super();
         this.allowDrag = false;
         var _loc1_:UISkin = UIManager.getUISkin("guide_new_hero");
         this.addChild(_loc1_);
         var _loc2_:ImgButton = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         _loc2_.x = this.width - 37;
         _loc2_.y = 7;
         _loc2_.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
         this.addChild(_loc2_);
         this.heroHead = new Icon();
         this.heroHead.x = 17;
         this.heroHead.y = 19;
         this.heroHead.setMask(70,70);
         this.addChild(this.heroHead);
         var _loc3_:UISkin = UIManager.getUISkin("newHeroText");
         _loc3_.x = 97;
         _loc3_.y = 46;
         addChild(_loc3_);
         var _loc4_:Button = new Button(Globalization.getString("ui.28"),null,70,UIManager.getMultiUISkin("button_big"));
         _loc4_.setTextOffset(0,-1);
         _loc4_.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         _loc4_.x = 140;
         _loc4_.y = 70;
         this.addChild(_loc4_);
         var _loc5_:MovieClip = AssetManager.getMc("zhaomuMc");
         _loc5_.mouseChildren = false;
         _loc5_.mouseEnabled = false;
         _loc5_.x = 175;
         _loc5_.y = 85;
         addChild(_loc5_);
         this.newheroName = new Label("",TextFormatLib.format_0xffec9f_14,[FilterLib.glow_0x272727]);
         this.newheroName.x = 106;
         this.newheroName.y = 18;
         this.addChild(this.newheroName);
      }
      
      public function setData(param1:int, param2:String, param3:int) : void
      {
         this._htid = param1;
         this.hearUrl = UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1));
         this.heroHead.setData(this.hearUrl);
         this._curMapID = param3;
         this.newheroName.text = HeroDataUtil.indexHeroNameBytid(param1);
      }
      
      private function confirmGotoNPC() : void
      {
         var townNpc:XML;
         MainData.getInstance().tavernData.recuritedHero = this._htid;
         townNpc = XmlManager.getXml("townnpc");
         MapLine.instance.findNpc(townNpc.children().(@townID == _curMapID).@pubID);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         if(BattleConst.isBattle)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ui.29"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(GameScene.getCurrentScene() != GameScene.TOWN)
         {
            PopUpCenter.confirmWin(Globalization.getString("ui.30"),this.confirmGotoNPC,null,0,true);
         }
         else
         {
            this.confirmGotoNPC();
         }
         this.close();
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         this.visible = false;
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
   }
}

