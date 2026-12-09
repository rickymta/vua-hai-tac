package ordeal.mvc.view.ui.formation
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.Monstersquad;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.MonsterData;
   import util.Globalization;
   
   public class PertnerOrdealBattleWindow extends UISprite
   {
      
      public var formationComp:FormationBattleComp;
      
      public var myFormationComp:FormationBattleComp;
      
      public var tabBar:TabPane;
      
      public var btn_startBattle:ImgButton;
      
      public var level:int;
      
      private var _boxReward:Object;
      
      public var selectedIndex:int;
      
      private var arenaSelect:UISkin;
      
      private var _tf_level:Label;
      
      private var _tf_condition:Label;
      
      private var _tf_award:Label;
      
      private var _tf_dis:Label;
      
      private var _tf_name:Label;
      
      private var _tf_boss_c0:Label;
      
      private var _tf_boss_c1:Label;
      
      private var _tf_boss_c3:Label;
      
      private var _tf_boss_c2:Label;
      
      private var _tf_boss_c4:Label;
      
      private var _slot:Icon;
      
      private var _battleFunc:Function;
      
      public function PertnerOrdealBattleWindow()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.selectedIndex = 4;
         var _loc1_:UISkin = addChild(UIManager.getUISkin("group_bg")) as UISkin;
         _loc1_.setSize(645,195);
         this.addChild(_loc1_);
         _loc1_.x = 7;
         _loc1_.y = 4;
         this.formationComp = new FormationBattleComp(true);
         this.addChild(this.formationComp);
         this.formationComp.x = 467;
         this.formationComp.y = 18;
         this.myFormationComp = new FormationBattleComp();
         this.addChild(this.myFormationComp);
         this.myFormationComp.x = 25;
         this.myFormationComp.y = 18;
         var _loc2_:UISkin = UIManager.getUISkin("enemy");
         this.addChild(_loc2_);
         _loc2_.x = 608;
         _loc2_.y = 10;
         _loc2_ = UIManager.getUISkin("my");
         this.addChild(_loc2_);
         _loc2_.x = 12;
         _loc2_.y = 10;
         _loc2_ = UIManager.getUISkin("vs");
         this.addChild(_loc2_);
         _loc2_.x = (this.width - _loc2_.width) / 2;
         _loc2_.y = 63 - 17;
         var _loc3_:UISprite = new UISprite();
         this.addChild(_loc3_);
         _loc3_.x = 19;
         _loc3_.y = 223 - 17;
         _loc1_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc1_.setSize(660,80);
         _loc3_.addChild(_loc1_);
         _loc1_.x = -20;
         _loc1_.y = -2;
         _loc1_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc1_.setSize(660,70);
         _loc3_.addChild(_loc1_);
         _loc1_.x = -20;
         _loc1_.y = 90;
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc3_.addChild(_loc1_);
         _loc1_.setSize(75,25);
         _loc1_.x = -17;
         _loc1_.y = 80;
         this._slot = new Icon();
         this._slot.x = 25;
         this._slot.y = 1;
         var _loc4_:UISkin = UIManager.getUISkin("slot_bg");
         _loc4_.setSize(71,71);
         this._slot.addChild(_loc4_);
         _loc3_.addChild(this._slot);
         this._tf_level = new Label("",TextFormatLib.format_0xffb932_12px);
         this._tf_level.x = 112;
         this._tf_level.y = 3;
         _loc3_.addChild(this._tf_level);
         this._tf_name = new Label("",TextFormatLib.format_0xffb932_12px);
         this._tf_name.x = 162;
         this._tf_name.y = 3;
         _loc3_.addChild(this._tf_name);
         this._tf_dis = new Label("",TextFormatLib.format_0xffb932_12px);
         this._tf_dis.x = 112;
         this._tf_dis.y = 23;
         _loc3_.addChild(this._tf_dis);
         _loc2_ = UIManager.getUISkin("line");
         _loc2_.setSize(210,2);
         _loc3_.addChild(_loc2_);
         _loc2_.x = 105;
         _loc2_.y = 45;
         this._tf_condition = new Label("",TextFormatLib.format_0x00a8ff_12px);
         this._tf_condition.x = 112;
         this._tf_condition.y = 50;
         this._tf_condition.htmlText = Globalization.getString("pertnerOrdeal.13");
         _loc3_.addChild(this._tf_condition);
         this._tf_award = new Label("",TextFormatLib.format_0xffb932_12px);
         this._tf_award.x = -10;
         this._tf_award.y = 81;
         _loc3_.addChild(this._tf_award);
         this._tf_boss_c0 = new Label("",TextFormatLib.format_0x00FF00_12px_6);
         this._tf_boss_c0.x = 25;
         this._tf_boss_c0.y = 120;
         _loc3_.addChild(this._tf_boss_c0);
         this._tf_boss_c1 = new Label("",TextFormatLib.format_0x00FF00_12px_6);
         this._tf_boss_c1.x = 25;
         this._tf_boss_c1.y = 110;
         _loc3_.addChild(this._tf_boss_c1);
         this._tf_boss_c2 = new Label("",TextFormatLib.format_0x00FF00_12px_6);
         this._tf_boss_c2.x = 250;
         this._tf_boss_c2.y = 110;
         _loc3_.addChild(this._tf_boss_c2);
         this._tf_boss_c3 = new Label("",TextFormatLib.format_0x00FF00_12px_6);
         this._tf_boss_c3.x = 25;
         this._tf_boss_c3.y = 135;
         _loc3_.addChild(this._tf_boss_c3);
         this._tf_boss_c4 = new Label("",TextFormatLib.format_0x00FF00_12px_6);
         this._tf_boss_c4.x = 250;
         this._tf_boss_c4.y = 135;
         _loc3_.addChild(this._tf_boss_c4);
         this.btn_startBattle = new ImgButton(UIManager.getMultiUISkin("btn_play"));
         this.addChild(this.btn_startBattle);
         this.btn_startBattle.setTextOffset(0,-3);
         this.btn_startBattle.addEventListener(MouseEvent.CLICK,this.onStartbattleHandler);
         this.btn_startBattle.x = 510;
         this.btn_startBattle.y = 307;
      }
      
      protected function onStartbattleHandler(param1:MouseEvent) : void
      {
         this._battleFunc && this._battleFunc();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function setTipData() : void
      {
      }
      
      override public function get width() : Number
      {
         return 670;
      }
      
      public function setState(param1:Array) : void
      {
         this._tf_boss_c1.filters = param1[0] == 0 ? [FilterLib.enbaleFilter] : null;
         this._tf_boss_c2.filters = param1[1] == 0 ? [FilterLib.enbaleFilter] : null;
         this._tf_boss_c3.filters = param1[2] == 0 ? [FilterLib.enbaleFilter] : null;
         this._tf_boss_c4.filters = param1[3] == 0 ? [FilterLib.enbaleFilter] : null;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc10_:HeroDetailData = null;
         var _loc11_:int = 0;
         var _loc12_:Vector.<MonsterData> = null;
         var _loc2_:MonsterData = param1 as MonsterData;
         (this.myFormationComp.formationSlots[4] as FormationBattleSlot).setItem(MainData.getInstance().groupData.roleModle);
         var _loc3_:Dictionary = this.formationComp.formationSlots;
         var _loc4_:int = int(_loc2_.armyId);
         var _loc5_:Monstersquad = CopyManager.getMonstersquad(_loc4_);
         var _loc6_:Dictionary = new Dictionary();
         var _loc7_:Array = [];
         for each(_loc8_ in _loc5_.monsterID)
         {
            _loc7_.push(_loc8_);
            if(_loc8_)
            {
               _loc9_ = new Object();
               _loc9_.hid = _loc9_.htid = _loc8_;
               _loc9_.level = HeroDataUtil.indexHeroLevel(_loc8_);
               _loc10_ = new HeroDetailData(_loc9_);
               _loc10_.curHp = _loc10_.maxHp;
               _loc6_[_loc8_] = _loc10_;
            }
         }
         this.formationComp.updateData(_loc7_,_loc6_,false);
         if(_loc2_.isBoss)
         {
            _loc11_ = LevelInfo.getInstance().level;
            _loc12_ = LevelInfo.getInstance().levelList[_loc11_].monsterList;
            this._tf_boss_c1.text = _loc12_[0].describe;
            this._tf_boss_c2.text = _loc12_[1].describe;
            this._tf_boss_c3.text = _loc12_[2].describe;
            this._tf_boss_c4.text = _loc12_[3].describe;
            this._tf_boss_c0.visible = false;
            this._tf_award.text = Globalization.getString("pertnerOrdeal.14");
         }
         else
         {
            this._tf_boss_c0.text = _loc2_.describe;
            this._tf_award.text = Globalization.getString("pertnerOrdeal.15");
            this._tf_boss_c1.visible = false;
            this._tf_boss_c2.visible = false;
            this._tf_boss_c3.visible = false;
            this._tf_boss_c4.visible = false;
         }
         this._tf_level.text = "Lv." + _loc2_.level;
         this._tf_name.text = _loc2_.name;
         this._tf_dis.text = _loc2_.info;
         this._slot.setData(UrlManager.getItemImgUrl(_loc2_.icon));
      }
   }
}

